import { Configuration, DefaultApi, type V1LoginPost200Response, type V1LoginPostRequest, type V1RegisterPostRequest, type V1RegisterPost200Response } from '~/packages/api-client'
import { useCookie } from '#app'

class Api extends DefaultApi {
  private saveToken: (token: string) => void

  constructor(
    { basePath, token, saveToken }:
    {
      basePath: string
      token?: string
      saveToken: (token: string) => void
    }
  ) {
    super(new Configuration({ basePath, accessToken: token }))
    this.saveToken = saveToken
  }

  override async v1LoginPost(v1LoginPostRequest?: V1LoginPostRequest, options?: RawAxiosRequestConfig): Promise<AxiosResponse<V1LoginPost200Response, any>> {
    const response = await super.v1LoginPost(v1LoginPostRequest, options)
    const token = response.data.token!
    this.saveToken(token)
    this.configuration = new Configuration({
      basePath: this.configuration!.basePath,
      accessToken: token,
    })
    return response
  }

  async v1RegisterPost(v1RegisterPostRequest?: V1RegisterPostRequest, options?: RawAxiosRequestConfig): Promise<AxiosResponse<V1RegisterPost200Response, any>> {
    const parent = (DefaultApi.prototype as any);
    let response;
    if (typeof parent.v1RegisterPost === 'function') {
      response = await parent.v1RegisterPost.call(this, v1RegisterPostRequest, options);
    } else {
      response = await this.axios.post(
        this.basePath + '/v1/register',
        v1RegisterPostRequest,
        options
      );
    }
    const token = response.data.token;
    if (token) {
      this.saveToken(token);
      this.configuration = new Configuration({
        basePath: this.configuration!.basePath,
        accessToken: token,
      });
    }
    return response;
  }
}

export default defineNuxtPlugin((nuxtApp) => {
  const token = process.client ? localStorage.getItem('token') : null

  const api = new Api({
    basePath: nuxtApp.$config.public.apiUrl,
    token: token ?? undefined,
    saveToken(token) {
      if (process.client) {
        localStorage.setItem('token', token)
        document.cookie = `token=${token}; path=/`
        try { useCookie('token').value = token } catch(e) {}
      }
    },
  })

  // Intercepteur global pour gérer les 401
  if (process.client) {
    api['axios'].interceptors.response.use(
      response => response,
      error => {
        if (error.response && error.response.status === 401) {
          localStorage.removeItem('token')
          window.location.href = '/login'
        }
        return Promise.reject(error)
      }
    )
  }

  return {
    provide: { api },
  }
})
