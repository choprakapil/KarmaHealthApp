'use client'

import { useEffect, useState } from 'react'
import { getCookie } from 'cookies-next'
import { useRouter } from 'next/navigation'
import { Button } from '@/components/ui/button'
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs'
import { Table, TableBody, TableCaption, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table'

interface User {
  id: string
  firebase_uid: string
  role: string
}

interface LoginLog {
  log_id: number;
  user_id: string;
  login_timestamp: string;
  ip_address: string;
  user_agent: string;
}

export default function AdminDashboard() {
  const [users, setUsers] = useState<User[]>([])
  const [loginHistory, setLoginHistory] = useState<LoginLog[]>([])
  const router = useRouter()

  useEffect(() => {
    const token = getCookie('token')
    if (token !== '"DEV_TOKEN_ADMIN"') {
      router.push('/login')
      return; // Stop execution if not authenticated
    }

    async function fetchData() {
      const authHeader = `Bearer ${getCookie('token')}`;

      // Fetch Users
      // Mock data for now
      const mockUsers: User[] = [
        { id: 'uuid-1', firebase_uid: 'fb-1', role: 'FITNESS_USER' },
        { id: 'uuid-2', firebase_uid: 'fb-2', role: 'PATIENT' },
        { id: 'uuid-3', firebase_uid: 'fb-3', role: 'DOCTOR' },
      ]
      setUsers(mockUsers)

      // Fetch Login History
      try {
        const res = await fetch('http://localhost:3000/admin/login-history', {
          headers: { 'Authorization': authHeader },
        });
        if (res.ok) {
          const data = await res.json();
          setLoginHistory(data);
        } else {
          console.error('Failed to fetch login history');
        }
      } catch (error) {
        console.error('Error fetching login history:', error);
      }
    }

    fetchData()
  }, [router])

  const promoteUser = async (userId: string) => { /* ... existing promoteUser logic ... */ }

  return (
    <div className="min-h-screen bg-background text-primary p-8">
      <div className="flex justify-between items-center mb-8">
        <h1 className="text-3xl font-bold">Admin Dashboard</h1>
        <Button onClick={() => router.push('/login')} variant="outline" className="border-primary text-primary hover:bg-primary hover:text-white">Logout</Button>
      </div>

      <Tabs defaultValue="users" className="w-full">
        <TabsList className="bg-transparent mb-6">
          <TabsTrigger value="users" className="text-lg data-[state=active]:bg-primary data-[state=active]:text-white">Users</TabsTrigger>
          <TabsTrigger value="login-history" className="text-lg data-[state=active]:bg-primary data-[state=active]:text-white">Login History</TabsTrigger>
          <TabsTrigger value="appointments" className="text-lg data-[state=active]:bg-primary data-[state=active]:text-white">Appointments</TabsTrigger>
        </TabsList>

        <TabsContent value="users"> {/* ... existing user management table ... */}</TabsContent>

        <TabsContent value="login-history" className="bg-white shadow-md rounded-xl p-6">
           <h2 className="text-2xl font-semibold mb-4">Recent User Logins</h2>
          <Table>
            <TableCaption>A list of the 100 most recent user logins.</TableCaption>
            <TableHeader>
              <TableRow>
                <TableHead>User ID</TableHead>
                <TableHead>Timestamp</TableHead>
                <TableHead>IP Address</TableHead>
                <TableHead>User Agent</TableHead>
              </TableRow>
            </TableHeader>
            <TableBody>
              {loginHistory.map((log) => (
                <TableRow key={log.log_id}>
                  <TableCell>{log.user_id.substring(0, 8)}...</TableCell>
                  <TableCell>{new Date(log.login_timestamp).toLocaleString()}</TableCell>
                  <TableCell>{log.ip_address}</TableCell>
                  <TableCell>{log.user_agent}</TableCell>
                </TableRow>
              ))}
            </TableBody>
          </Table>
        </TabsContent>

        <TabsContent value="appointments"> {/* ... existing appointments placeholder ... */}</TabsContent>
      </Tabs>
    </div>
  )
}
