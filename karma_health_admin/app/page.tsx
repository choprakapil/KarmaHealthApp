'use client'

import { useState } from 'react'
import { setCookie } from 'cookies-next'
import { useRouter } from 'next/navigation'

export default function LoginPage() {
  const [username, setUsername] = useState('')
  const router = useRouter()

  const handleLogin = () => {
    if (username === 'admin') {
      setCookie('token', 'DEV_TOKEN_ADMIN')
      router.push('/admin')
    } else if (username === 'doctor') {
      setCookie('token', 'DEV_TOKEN_DOCTOR')
      router.push('/doctor')
    } else {
      alert('Invalid username')
    }
  }

  return (
    <div className="min-h-screen bg-background flex items-center justify-center">
      <div className="p-8 bg-white shadow-md rounded-md">
        <h1 className="text-2xl font-bold text-primary mb-4">Karma Health Admin</h1>
        <input
          type="text"
          placeholder="Username (admin or doctor)"
          value={username}
          onChange={(e) => setUsername(e.target.value)}
          className="w-full p-2 border rounded mb-4"
        />
        <button onClick={handleLogin} className="w-full bg-primary text-white p-2 rounded">
          Login
        </button>
      </div>
    </div>
  )
}
