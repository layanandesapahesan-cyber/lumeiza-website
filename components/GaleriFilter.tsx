'use client'

import { useCallback, useMemo } from 'react'
import { useRouter, usePathname, useSearchParams } from 'next/navigation'
import { Grid3x3, Image, FileText, Sparkles, LayoutGrid } from 'lucide-react'

const categories = [
  { name: 'Semua', value: 'all', icon: LayoutGrid },
  { name: 'Icon', value: 'Icon', icon: Grid3x3 },
  { name: 'Ilustrasi', value: 'Ilustrasi', icon: Image },
  { name: 'Template', value: 'Template', icon: FileText },
  { name: 'Lottie', value: 'Lottie', icon: Sparkles },
] as const

interface Props {
  initialCategory?: string
}

export default function GaleriFilter({ initialCategory = 'all' }: Props) {
  const router = useRouter()
  const pathname = usePathname()
  const searchParamsRef = useRef('')

  // Stable searchParams ref update
  useEffect(() => {
    searchParamsRef.current = useSearchParams().toString()
  }, [])

  const handleFilter = useCallback((categoryValue: string) => {
    const params = new URLSearchParams(searchParamsRef.current)
    params.delete('page')
    
    if (categoryValue === 'all') {
      params.delete('kategori')
    } else {
      params.set('kategori', categoryValue)
    }
    
    const queryString = params.toString()
    router.push(`${pathname}?${queryString}`)
    searchParamsRef.current = queryString
  }, [router, pathname])

  const currentCategory = initialCategory || 'all'

  return (
    <div className="flex flex-wrap gap-2 mb-8">
      {categories.map(({ name, value, icon: Icon }) => (
        <button
          key={value}
          onClick={() => handleFilter(value)}
          className={`
            flex items-center gap-2 px-4 py-2 rounded-full text-sm font-medium transition-all
            ${currentCategory === value 
              ? 'bg-blue-600 text-white shadow-md' 
              : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
            }
          `}
        >
          <Icon className="w-4 h-4" />
          {name}
        </button>
      ))}
    </div>
  )
}

