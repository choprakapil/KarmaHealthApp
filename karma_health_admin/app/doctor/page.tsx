'use client'

import { useEffect, useState } from 'react'
import { getCookie } from 'cookies-next'
import { useRouter } from 'next/navigation'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs'
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card'
import { Textarea } from '@/components/ui/textarea'

interface Appointment {
  id: string
  patientName: string
  time: string
  status: string
}

export default function DoctorDashboard() {
  const [appointments, setAppointments] = useState<Appointment[]>([])
  const [prescriptionNote, setPrescriptionNote] = useState<string>('')
  const [medicine, setMedicine] = useState<string>('')
  const [patientId, setPatientId] = useState<string>('')
  const router = useRouter()

  useEffect(() => {
    const token = getCookie('token')
    if (token !== '"DEV_TOKEN_DOCTOR"') {
      router.push('/login')
    }

    // Mock data for appointments
    const mockAppointments: Appointment[] = [
      { id: 'appt-1', patientName: 'Alice Smith', time: '10:00 AM', status: 'Pending' },
      { id: 'appt-2', patientName: 'Bob Johnson', time: '10:30 AM', status: 'In Progress' },
      { id: 'appt-3', patientName: 'Charlie Brown', time: '11:00 AM', status: 'Completed' },
    ]
    setAppointments(mockAppointments)
  }, [router])

  const handlePrescriptionSubmit = () => {
    if (!patientId || !prescriptionNote || !medicine) {
      alert('Please fill in all fields.')
      return
    }
    // TODO: Implement actual prescription submission to backend
    alert(`Prescription submitted for Patient ID: ${patientId}\nMedicine: ${medicine}\nNote: ${prescriptionNote}`)
  }

  return (
    <div className="min-h-screen bg-background text-primary p-8">
      <div className="flex justify-between items-center mb-8">
        <h1 className="text-3xl font-bold">Doctor Dashboard</h1>
        <Button onClick={() => router.push('/login')} variant="outline" className="border-primary text-primary hover:bg-primary hover:text-white">Logout</Button>
      </div>

      <Tabs defaultValue="appointments" className="w-full">
        <TabsList className="bg-transparent mb-6">
          <TabsTrigger value="appointments" className="text-lg data-[state=active]:bg-primary data-[state=active]:text-white">Appointments</TabsTrigger>
          <TabsTrigger value="prescriptions" className="text-lg data-[state=active]:bg-primary data-[state=active]:text-white">Prescriptions</TabsTrigger>
        </TabsList>

        <TabsContent value="appointments" className="grid grid-cols-1 lg:grid-cols-2 gap-6">
          <Card className="col-span-1 lg:col-span-1 bg-white shadow-md rounded-xl p-6">
            <CardHeader>
              <CardTitle className="text-2xl font-semibold text-primary">Upcoming Appointments</CardTitle>
            </CardHeader>
            <CardContent className="space-y-4">
              {appointments.map((appt) => (
                <Card key={appt.id} className="p-4 shadow-sm rounded-lg border border-gray-200">
                  <div className="flex justify-between items-center mb-2">
                    <h3 className="text-lg font-medium text-gray-800">{appt.patientName}</h3>
                    <span className="text-sm text-gray-500">{appt.time}</span>
                  </div>
                  <p className="text-sm text-gray-600">Status: {appt.status}</p>
                  {/* TODO: Add more appointment details or actions */}
                </Card>
              ))}
            </CardContent>
          </Card>

          {/* Placeholder for a different view if needed, e.g., Patient Queue */}
          <Card className="col-span-1 lg:col-span-1 bg-white shadow-md rounded-xl p-6 hidden">
            <CardHeader>
              <CardTitle className="text-2xl font-semibold text-primary">Patient Queue</CardTitle>
            </CardHeader>
            <CardContent>
              <p className="text-muted-foreground">Patient queue features will be listed here.</p>
            </CardContent>
          </Card>
        </TabsContent>

        <TabsContent value="prescriptions" className="bg-white shadow-md rounded-xl p-6">
          <h2 className="text-2xl font-semibold mb-4 text-primary">Issue Prescription</h2>
          <Card className="p-6 shadow-md rounded-xl">
            <CardHeader className="p-0 mb-4">
              <CardTitle className="text-xl font-semibold text-primary">Prescription Details</CardTitle>
            </CardHeader>
            <CardContent className="space-y-4 p-0">
              <div>
                <label htmlFor="patientId" className="block text-sm font-medium text-gray-700 mb-1">Patient ID</label>
                <Input
                  id="patientId"
                  placeholder="Enter Patient ID"
                  value={patientId}
                  onChange={(e) => setPatientId(e.target.value)}
                  className="px-4 py-2"
                />
              </div>
              <div>
                <label htmlFor="medicine" className="block text-sm font-medium text-gray-700 mb-1">Medicine</label>
                <Input
                  id="medicine"
                  placeholder="Enter Medicine Name"
                  value={medicine}
                  onChange={(e) => setMedicine(e.target.value)}
                  className="px-4 py-2"
                />
              </div>
              <div>
                <label htmlFor="note" className="block text-sm font-medium text-gray-700 mb-1">Notes</label>
                <Textarea
                  id="note"
                  placeholder="Enter any relevant notes"
                  value={prescriptionNote}
                  onChange={(e) => setPrescriptionNote(e.target.value)}
                  className="px-4 py-2"
                  rows={4}
                />
              </div>
              <Button
                onClick={handlePrescriptionSubmit}
                className="w-full bg-primary hover:bg-primary-hover text-white py-3 rounded-lg text-lg"
              >
                Submit Prescription
              </Button>
            </CardContent>
          </Card>
        </TabsContent>
      </Tabs>
    </div>
  )
}
