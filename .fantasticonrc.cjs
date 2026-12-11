module.exports = {
  inputDir: './icons',
  outputDir: './app/assets/fonts/action_link',
  name: 'acticons',
  fontTypes: ['woff2'],
  assetTypes: ['scss'],
  fontsUrl: '/action_link',
  prefix: 'o-acticon',
  normalize: false,
  fontHeight: 1000,
  templates: {
    scss: './icons/template.scss.hbs'
  },
  pathOptions: {
    scss: './app/assets/stylesheets/action_link/_acticons.scss'
  }
}
