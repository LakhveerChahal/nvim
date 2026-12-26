return {
  cmd = { 'deno', 'lsp' },
  root_markers = { 'deno.json', 'deno.jsonc' },
  workspace_required = true,
  filetypes = {
    'javascript',
    'javascriptreact',
    'javascript.jsx',
    'typescript',
    'typescriptreact',
    'typescript.tsx',
    'markdown',
  },
  settings = {
    deno = {
      enable = true,
      suggest = {
        imports = {
          hosts = {
            ['https://deno.land'] = true,
            ['https://jsr.io'] = true,
          },
        },
      },
    },
  },
}
