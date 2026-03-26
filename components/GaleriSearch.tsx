'use client'

import { useState, useEffect, useCallback, useRef } from 'react'
import { useRouter, usePathname, useSearchParams } from 'next/navigation'
import { Search, X } from 'lucide-react'
import { useDebounce } from '@/lib/useDebounce'

export default function GaleriSearch() {
  const router = useRouter()
  const pathname = usePathname()
  const searchParamsRef = useRef('')
  
  const searchParams = useSearchParams()
  const [searchTerm, setSearchTerm] = useState(searchParams.get('q') || '')
  const debouncedSearch = useDebounce(searchTerm, 300)

  // Update initial searchTerm only on mount
  useEffect(() => {
    const q = searchParams.get('q') || ''
    setSearchTerm(q)
    searchParamsRef.current = searchParams.toString()
  }, [])

  const updateSearch = useCallback((newSearch: string) => {
    const params = new URLSearchParams(searchParamsRef.current)
    params.set('page', '1') // Reset page
    
    if (newSearch) {
      params.set('q', newSearch)
    } else {
      params.delete('q')
    }
    
    const queryString = params.toString()
    router.push(`${pathname}?${queryString}`)
    searchParamsRef.current = queryString
  }, [router, pathname])

  useEffect(() => {
    updateSearch(debouncedSearch)
  }, [debouncedSearch, updateSearch])

  const clearSearch = useCallback(() => {
    setSearchTerm('')
  }, [])

  return (
    <div className="relative">
      <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-gray-400 w-5 h-5" />
      <input
        type="text"
        placeholder="Cari produk..."
        value={searchTerm}
        onChange={(e) => setSearchTerm(e.target.value)}
        className="w-full pl-10 pr-10 py-2 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500/20 focus:border-blue-500"
      />
      {searchTerm && (
        <button
          onClick={clearSearch}
          className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600"
        >
          <X className="w-5 h-5" />
        </button>
      )}
    </div>
  )
}

