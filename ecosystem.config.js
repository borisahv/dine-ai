// eslint-disable-next-line no-undef
module.exports = {
  apps: [
    {
      name: 'dms-api',
      cwd: './api',
      script: 'yarn',
      args: "start",
    },
    {
      name: 'nuxt0',
      cwd: './nuxt',
      script: 'yarn',
      args: "start",
    },
  ],
}
