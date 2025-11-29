function Pandoc(doc)
  -- Read the original markdown file to extract YAML front matter
  local file = io.open("math.md", "r")
  if not file then return doc end

  local content = file:read("*all")
  file:close()

  -- Extract YAML between --- delimiters
  local yaml_content = content:match("^%-%-%-\n(.-)%-%-%-")

  if yaml_content then
    local blocks = {}

    -- Create metadata section with YAML code block
    table.insert(blocks, pandoc.Header(2, "Metadata"))
    local code_block = pandoc.CodeBlock(yaml_content)
    code_block.attr = pandoc.Attr("", {"yaml"}, {{"breaklines", "true"}})
    table.insert(blocks, code_block)
    table.insert(blocks, pandoc.Para({}))

    -- Prepend metadata blocks to the document body
    for i, block in ipairs(doc.blocks) do
      table.insert(blocks, block)
    end
    doc.blocks = blocks
  end

  return doc
end
