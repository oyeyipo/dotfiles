return {
  'dkarter/kulala.nvim',
  name = 'kulala-v5.nvim',
  main = 'kulala',
  branch = 'main',
  submodules = false,
  build = 'scripts/build.lua',
  ft = { 'http', 'rest' },
  opts = { global_keymaps = true },
}
