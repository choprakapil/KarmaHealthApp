'use client'

import { useState } from 'react';
import { setCookie } from 'cookies-next';
import { useRouter } from 'next/navigation';
import { ThemeProvider } from 'next-themes'; // Assuming a theme provider will be set up
import { Input } from '@/components/ui/input'; // Assuming shadcn/ui components
import { Button } from '@/components/ui/button'; // Assuming shadcn/ui components

export default function LoginPage() {
  const [username, setUsername] = useState('');
  const router = useRouter();

  const handleLogin = (role: string) => {
    let token = '';
    switch (role) {
      case 'admin':
        token = '"DEV_TOKEN_ADMIN"';
        break;
      case 'doctor':
        token = '"DEV_TOKEN_DOCTOR"';
        break;
      default:
        alert('Invalid role');
        return;
    }
    setCookie('token', token);
    router.push(role === 'admin' ? '/admin' : '/doctor');
  };

  return (
    // Apply Tailwind classes directly for theme consistency
    <div className="min-h-screen bg-background flex items-center justify-center p-4">
      <div className="p-8 bg-white shadow-lg rounded-xl flex flex-col items-center space-y-6 w-full max-w-sm">
        <div className="flex flex-col items-center space-y-3">
          <h1 className="text-3xl font-bold text-primary">Karma Health Admin</h1>
          <p className="text-muted-foreground">Admin Panel Login</p>
        </div>

        <div className="w-full">
          <label htmlFor="username" className="block text-sm font-medium text-gray-700 mb-1">Username</label>
          <Input
            id="username"
            type="text"
            placeholder="Enter username (admin or doctor)"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
            className="px-4 py-3 rounded-lg border-primary/20 focus:ring-primary focus:border-primary"
          />
        </div>

        <div className="w-full space-y-3">
          <Button
            onClick={() => handleLogin(username)}
            className="w-full py-3 rounded-lg text-lg"
            // Dynamically set background based on role for login button
            style={{ backgroundColor: username === 'admin' ? 'var(--primary-color)' : username === 'doctor' ? 'var(--accent-color)' : 'var(--primary-color)' }}
          >
            {username === 'admin' ? 'Login as Admin' : username === 'doctor' ? 'Login as Doctor' : 'Login'}
          </Button>

          <Button
            variant="link"
            className="w-full text-primary"
            onClick={() => {
              // Logic for forgot password, if needed.
              alert('Forgot password functionality not implemented.');
            }}
          >
            Forgot Password?
          </Button>
        </div>
      </div>
    </div>
  );
}
