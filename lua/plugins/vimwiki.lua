return {
  'vimwiki/vimwiki',
  init = function()
    vim.g.vimwiki_path = '~/Documents/vimwiki/'
    vim.g.vimwiki_syntax = 'markdown'
    vim.g.vimwiki_ext = 'md'
    vim.g.vimwiki_links_space_char = '-'
  end,
}
