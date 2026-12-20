return {
  cmd = { 'typescript-language-server', '--stdio' },
  root_markers = { 'tsconfig.json', 'jsconfig.json', 'package.json', '.git' },
  filetypes = { 'typescript', 'typescriptreact', 'typescript.tsx', 'javascript', 'javascriptreact', 'javascript.jsx' },
  root_dir = function(bufnr, on_dir)
    -- Do not attach ts_ls in Deno projects.
    if vim.fs.root(bufnr, { 'deno.json', 'deno.jsonc' }) then
      return
    end

    local root = vim.fs.root(bufnr, { 'tsconfig.json', 'jsconfig.json', 'package.json', '.git' })
    if root then
      on_dir(root)
    end
  end,
  on_attach = function(client, bufnr)
    vim.keymap.set('n', '<leader>oi', function()
      vim.lsp.buf.code_action({
        apply = true,
        context = { only = { 'source.organizeImports' }, diagnostics = {} },
      })
    end, { buffer = bufnr, desc = 'Organize imports' })
  end,
  settings = {
    typescript = {
      inlayHints = {
        includeInlayParameterNameHints = 'all',
        includeInlayFunctionParameterTypeHints = true,
        includeInlayVariableTypeHints = true,
      },
    },
    javascript = {
      inlayHints = {
        includeInlayParameterNameHints = 'all',
        includeInlayFunctionParameterTypeHints = true,
        includeInlayVariableTypeHints = true,
      },
    },
  },
}
