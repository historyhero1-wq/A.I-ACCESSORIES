const rawApiBaseUrl =
  import.meta.env.VITE_API_BASE_URL?.replace(/\/$/, '') ||
  'http://localhost/abid%20bahi%20project/acceserios%20website/backend/api'

const apiBaseUrl = rawApiBaseUrl.replace(/Rims-Craftie-Area-FullStack-EC-React-PHP-Mysql/gi, 'acceserios%20website')

export function resolveImageUrl(image: string): string {
  if (!image?.trim()) {
    return image
  }

  if (image.startsWith('blob:') || image.startsWith('data:')) {
    return image
  }

  const uploadBase = apiBaseUrl.replace(/\/api\/?$/, '')

  const uploadsPath = image.match(/\/uploads\/(?:categories|products|banners)\/[^\s?#]+/i)
  if (uploadsPath) {
    return `${uploadBase}${uploadsPath[0]}`
  }

  if (/^(https?:)?\/\//i.test(image)) {
    return image
  }

  return image.startsWith('/') ? `${uploadBase}${image}` : `${uploadBase}/${image}`
}
