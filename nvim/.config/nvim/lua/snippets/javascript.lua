local ls = require("luasnip")

local FUNCTION_TYPES = {
  function_declaration = true,
  function_expression = true,
  arrow_function = true,
  method_definition = true,
  generator_function = true,
  generator_function_declaration = true,
  function_signature = true,
  method_signature = true,
}

local function is_function(node)
  return node ~= nil and FUNCTION_TYPES[node:type()] == true
end

local function field_first(node, name)
  local list = node:field(name)
  return list and list[1] or nil
end

local function collect_names(node, out)
  if not node then
    return
  end
  local ntype = node:type()

  if ntype == "identifier" or ntype == "shorthand_property_identifier_pattern" then
    table.insert(out, vim.treesitter.get_node_text(node, 0))
  elseif ntype == "pair_pattern" then
    collect_names(field_first(node, "value"), out)
  elseif ntype == "assignment_pattern" then
    collect_names(field_first(node, "left"), out)
  elseif ntype == "rest_pattern" or ntype == "object_pattern" or ntype == "array_pattern" then
    for child in node:iter_children() do
      if child:named() then
        collect_names(child, out)
      end
    end
  elseif ntype == "required_parameter" or ntype == "optional_parameter" then
    collect_names(field_first(node, "pattern") or field_first(node, "name"), out)
  end
end

local function unwrap_param(node)
  while node do
    local ntype = node:type()
    if ntype == "required_parameter" or ntype == "optional_parameter" then
      node = field_first(node, "pattern") or field_first(node, "name")
    elseif ntype == "assignment_pattern" then
      node = field_first(node, "left")
    else
      return node
    end
  end
  return nil
end

local function extract_props(func)
  local result = { names = {}, destructured = false }
  if not func then
    return result
  end

  local first
  local single = field_first(func, "parameter")
  if single then
    first = single
  else
    local plist = field_first(func, "parameters")
    if plist then
      for child in plist:iter_children() do
        if child:named() then
          first = child
          break
        end
      end
    end
  end

  local unwrapped = unwrap_param(first)
  if not unwrapped then
    return result
  end

  if unwrapped:type() == "object_pattern" then
    result.destructured = true
    for child in unwrapped:iter_children() do
      if child:named() then
        collect_names(child, result.names)
      end
    end
  end

  return result
end

local function find_enclosing_function(node)
  while node do
    if is_function(node) then
      return node
    end
    node = node:parent()
  end
  return nil
end

local function find_next_function(root, start_row)
  local best, best_row, best_col = nil, math.huge, math.huge

  local function walk(node)
    if is_function(node) then
      local sr, sc = node:start()
      if sr >= start_row and (sr < best_row or (sr == best_row and sc < best_col)) then
        best, best_row, best_col = node, sr, sc
      end
    end
    for child in node:iter_children() do
      walk(child)
    end
  end

  walk(root)
  return best
end

local function find_function_node()
  local bufnr = vim.api.nvim_get_current_buf()
  local cur = vim.api.nvim_win_get_cursor(0)
  local row, col = cur[1] - 1, cur[2]

  local ok, parser = pcall(vim.treesitter.get_parser, bufnr)
  if not ok or not parser then
    return nil
  end

  local trees = parser:parse()
  if not trees or not trees[1] then
    return nil
  end

  local root = trees[1]:root()

  local at_cursor = root:named_descendant_for_range(row, col, row, col)
  local enclosing = find_enclosing_function(at_cursor)
  if enclosing then
    return enclosing
  end

  return find_next_function(root, row)
end

local function build_properties()
  local props = extract_props(find_function_node())

  if not props.destructured or #props.names == 0 then
    return ls.snippet_node(nil, { ls.text_node("") })
  end

  local lines = {}
  for _, p in ipairs(props.names) do
    table.insert(lines, " * @property {type} " .. vim.trim(p))
  end
  table.insert(lines, "")

  return ls.snippet_node(nil, { ls.text_node(lines) })
end

return {
  ls.snippet("jsdoc", {
    ls.text_node({ "/**", " * " }),
    ls.insert_node(1, "Description"),
    ls.text_node({ "", " * ", " * @typedef {Object} Props", "" }),

    ls.dynamic_node(2, build_properties, {}),

    ls.text_node({
      " * @param {Props} props",
      " * @returns {React.ReactElement<Props>}",
      " **/",
    }),
  }),
}
