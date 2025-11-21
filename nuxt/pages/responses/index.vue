<template>
  <div class="container mx-auto p-6">
    <div class="mb-8">
      <div class="flex justify-between items-center">
        <div>
          <h1 class="text-3xl font-bold text-gray-900">Responses</h1>
          <p class="text-gray-600 mt-2">View and manage all form responses</p>
        </div>
        <div class="flex space-x-2">
          <Button variant="outline" @click="exportResponses">
            <Icon name="lucide:download" class="w-4 h-4 mr-2" />
            Export
          </Button>
          <Button variant="outline" @click="refreshData">
            <Icon name="lucide:refresh-cw" class="w-4 h-4 mr-2" />
            Refresh
          </Button>
        </div>
      </div>
    </div>

    <!-- Filters -->
    <Card class="mb-6">
      <CardContent class="p-4">
        <div class="grid grid-cols-1 md:grid-cols-5 gap-4">
          <div>
            <Label for="organization">Organization</Label>
            <Select v-model="filters.organizationId">
              <SelectTrigger>
                <SelectValue placeholder="All Organizations" />
              </SelectTrigger>
              <SelectContent>
                <SelectItem value="">All Organizations</SelectItem>
                <SelectItem v-for="org in organizations" :key="org.id" :value="org.id">
                  {{ org.name }}
                </SelectItem>
              </SelectContent>
            </Select>
          </div>
          
          <div>
            <Label for="project">Project</Label>
            <Select v-model="filters.projectId">
              <SelectTrigger>
                <SelectValue placeholder="All Projects" />
              </SelectTrigger>
              <SelectContent>
                <SelectItem value="">All Projects</SelectItem>
                <SelectItem v-for="project in filteredProjects" :key="project.id" :value="project.id">
                  {{ project.name }}
                </SelectItem>
              </SelectContent>
            </Select>
          </div>
          
          <div>
            <Label for="form">Form</Label>
            <Select v-model="filters.formId">
              <SelectTrigger>
                <SelectValue placeholder="All Forms" />
              </SelectTrigger>
              <SelectContent>
                <SelectItem value="">All Forms</SelectItem>
                <SelectItem v-for="form in filteredForms" :key="form.id" :value="form.id">
                  {{ form.name }}
                </SelectItem>
              </SelectContent>
            </Select>
          </div>
          
          <div>
            <Label for="dateRange">Date Range</Label>
            <Select v-model="filters.dateRange">
              <SelectTrigger>
                <SelectValue placeholder="All Time" />
              </SelectTrigger>
              <SelectContent>
                <SelectItem value="">All Time</SelectItem>
                <SelectItem value="today">Today</SelectItem>
                <SelectItem value="week">This Week</SelectItem>
                <SelectItem value="month">This Month</SelectItem>
                <SelectItem value="quarter">This Quarter</SelectItem>
                <SelectItem value="year">This Year</SelectItem>
              </SelectContent>
            </Select>
          </div>
          
          <div>
            <Label for="search">Search</Label>
            <Input 
              v-model="filters.search" 
              placeholder="Search responses..."
              class="w-full"
            />
          </div>
        </div>
      </CardContent>
    </Card>

    <!-- Stats Cards -->
    <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-6">
      <Card>
        <CardContent class="p-4">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-sm font-medium text-gray-600">Total Responses</p>
              <p class="text-2xl font-bold text-gray-900">{{ stats.totalResponses }}</p>
            </div>
            <div class="p-2 bg-blue-100 rounded-lg">
              <Icon name="lucide:clipboard-list" class="w-6 h-6 text-blue-600" />
            </div>
          </div>
        </CardContent>
      </Card>

      <Card>
        <CardContent class="p-4">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-sm font-medium text-gray-600">Today</p>
              <p class="text-2xl font-bold text-gray-900">{{ stats.todayResponses }}</p>
            </div>
            <div class="p-2 bg-green-100 rounded-lg">
              <Icon name="lucide:calendar" class="w-6 h-6 text-green-600" />
            </div>
          </div>
        </CardContent>
      </Card>

      <Card>
        <CardContent class="p-4">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-sm font-medium text-gray-600">This Week</p>
              <p class="text-2xl font-bold text-gray-900">{{ stats.weekResponses }}</p>
            </div>
            <div class="p-2 bg-purple-100 rounded-lg">
              <Icon name="lucide:trending-up" class="w-6 h-6 text-purple-600" />
            </div>
          </div>
        </CardContent>
      </Card>

      <Card>
        <CardContent class="p-4">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-sm font-medium text-gray-600">Avg. Completion</p>
              <p class="text-2xl font-bold text-gray-900">{{ stats.avgCompletion }}%</p>
            </div>
            <div class="p-2 bg-orange-100 rounded-lg">
              <Icon name="lucide:target" class="w-6 h-6 text-orange-600" />
            </div>
          </div>
        </CardContent>
      </Card>
    </div>

    <!-- Responses Table -->
    <Card>
      <CardHeader>
        <CardTitle>All Responses</CardTitle>
        <CardDescription>View and manage form responses</CardDescription>
      </CardHeader>
      <CardContent>
        <Table>
          <TableHeader>
            <TableRow>
              <TableHead>ID</TableHead>
              <TableHead>Form</TableHead>
              <TableHead>Organization</TableHead>
              <TableHead>Project</TableHead>
              <TableHead>Submitted By</TableHead>
              <TableHead>Submitted At</TableHead>
              <TableHead>Status</TableHead>
              <TableHead>Actions</TableHead>
            </TableRow>
          </TableHeader>
          <TableBody>
            <TableRow v-for="response in filteredResponses" :key="response.id">
              <TableCell class="font-mono text-sm">{{ response.id.slice(0, 8) }}...</TableCell>
              <TableCell>
                <div>
                  <p class="font-medium">{{ response.form.name }}</p>
                  <p class="text-sm text-gray-500">{{ response.form.description }}</p>
                </div>
              </TableCell>
              <TableCell>{{ response.organization.name }}</TableCell>
              <TableCell>{{ response.project.name }}</TableCell>
              <TableCell>
                <div>
                  <p class="font-medium">{{ response.submittedBy.firstName }} {{ response.submittedBy.lastName }}</p>
                  <p class="text-sm text-gray-500">{{ response.submittedBy.email }}</p>
                </div>
              </TableCell>
              <TableCell>{{ formatDate(response.submittedAt) }}</TableCell>
              <TableCell>
                <Badge :variant="getStatusVariant(response.status)">
                  {{ response.status }}
                </Badge>
              </TableCell>
              <TableCell>
                <DropdownMenu>
                  <DropdownMenuTrigger as-child>
                    <Button variant="ghost" size="sm">
                      <Icon name="lucide:more-horizontal" class="w-4 h-4" />
                    </Button>
                  </DropdownMenuTrigger>
                  <DropdownMenuContent>
                    <DropdownMenuItem @click="viewResponse(response)">
                      <Icon name="lucide:eye" class="w-4 h-4 mr-2" />
                      View Details
                    </DropdownMenuItem>
                    <DropdownMenuItem @click="exportResponse(response)">
                      <Icon name="lucide:download" class="w-4 h-4 mr-2" />
                      Export
                    </DropdownMenuItem>
                    <DropdownMenuItem @click="printResponse(response)">
                      <Icon name="lucide:printer" class="w-4 h-4 mr-2" />
                      Print
                    </DropdownMenuItem>
                    <DropdownMenuSeparator />
                    <DropdownMenuItem @click="deleteResponse(response)" class="text-red-600">
                      <Icon name="lucide:trash-2" class="w-4 h-4 mr-2" />
                      Delete
                    </DropdownMenuItem>
                  </DropdownMenuContent>
                </DropdownMenu>
              </TableCell>
            </TableRow>
          </TableBody>
        </Table>

        <!-- Empty State -->
        <div v-if="filteredResponses.length === 0" class="text-center py-12">
          <Icon name="lucide:clipboard-list" class="w-16 h-16 text-gray-400 mx-auto mb-4" />
          <h3 class="text-lg font-medium text-gray-900 mb-2">No responses found</h3>
          <p class="text-gray-600">No responses match your current filters</p>
        </div>
      </CardContent>
    </Card>
  </div>
</template>

<script setup lang="ts">
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import { Badge } from '@/components/ui/badge'
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '@/components/ui/select'
import { DropdownMenu, DropdownMenuContent, DropdownMenuItem, DropdownMenuSeparator, DropdownMenuTrigger } from '@/components/ui/dropdown-menu'
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '@/components/ui/table'

definePageMeta({
  layout: 'default'
})

// Filters
const filters = ref({
  organizationId: '',
  projectId: '',
  formId: '',
  dateRange: '',
  search: ''
})

// Stats
const stats = ref({
  totalResponses: 2347,
  todayResponses: 23,
  weekResponses: 156,
  avgCompletion: 87
})

// Mock data
const organizations = ref([
  { id: '1', name: 'Restaurant Group A' },
  { id: '2', name: 'Caf├® Chain B' },
  { id: '3', name: 'Fine Dining C' }
])

const projects = ref([
  { id: '1', name: 'Customer Feedback', organizationId: '1' },
  { id: '2', name: 'Employee Survey', organizationId: '1' },
  { id: '3', name: 'Menu Preferences', organizationId: '2' },
  { id: '4', name: 'Service Quality', organizationId: '3' }
])

const forms = ref([
  { id: '1', name: 'Customer Satisfaction Survey', projectId: '1' },
  { id: '2', name: 'Employee Performance Review', projectId: '2' },
  { id: '3', name: 'Menu Item Rating', projectId: '3' }
])

const responses = ref([
  {
    id: 'resp-001',
    form: { id: '1', name: 'Customer Satisfaction Survey', description: 'Customer feedback form' },
    organization: { id: '1', name: 'Restaurant Group A' },
    project: { id: '1', name: 'Customer Feedback' },
    submittedBy: { firstName: 'John', lastName: 'Doe', email: 'john@example.com' },
    submittedAt: '2024-01-25T14:30:00Z',
    status: 'completed'
  },
  {
    id: 'resp-002',
    form: { id: '2', name: 'Employee Performance Review', description: 'Staff evaluation form' },
    organization: { id: '1', name: 'Restaurant Group A' },
    project: { id: '2', name: 'Employee Survey' },
    submittedBy: { firstName: 'Jane', lastName: 'Smith', email: 'jane@example.com' },
    submittedAt: '2024-01-25T13:15:00Z',
    status: 'completed'
  },
  {
    id: 'resp-003',
    form: { id: '3', name: 'Menu Item Rating', description: 'Menu feedback form' },
    organization: { id: '2', name: 'Caf├® Chain B' },
    project: { id: '3', name: 'Menu Preferences' },
    submittedBy: { firstName: 'Mike', lastName: 'Johnson', email: 'mike@example.com' },
    submittedAt: '2024-01-25T12:45:00Z',
    status: 'incomplete'
  }
])

// Computed properties
const filteredProjects = computed(() => {
  if (!filters.value.organizationId) return projects.value
  return projects.value.filter(project => project.organizationId === filters.value.organizationId)
})

const filteredForms = computed(() => {
  let result = forms.value

  if (filters.value.projectId) {
    result = result.filter(form => form.projectId === filters.value.projectId)
  }

  return result
})

const filteredResponses = computed(() => {
  let result = responses.value

  if (filters.value.organizationId) {
    result = result.filter(response => response.organization.id === filters.value.organizationId)
  }

  if (filters.value.projectId) {
    result = result.filter(response => response.project.id === filters.value.projectId)
  }

  if (filters.value.formId) {
    result = result.filter(response => response.form.id === filters.value.formId)
  }

  if (filters.value.search) {
    const search = filters.value.search.toLowerCase()
    result = result.filter(response => 
      response.form.name.toLowerCase().includes(search) ||
      response.submittedBy.firstName.toLowerCase().includes(search) ||
      response.submittedBy.lastName.toLowerCase().includes(search) ||
      response.submittedBy.email.toLowerCase().includes(search)
    )
  }

  return result
})

// Methods
function formatDate(dateString: string) {
  return new Date(dateString).toLocaleString()
}

function getStatusVariant(status: string) {
  switch (status) {
    case 'completed': return 'default'
    case 'incomplete': return 'secondary'
    case 'pending': return 'outline'
    default: return 'default'
  }
}

function viewResponse(response: any) {
  // TODO: Navigate to response details
  console.log('View response:', response.id)
}

function exportResponse(response: any) {
  // TODO: Export single response
  console.log('Export response:', response.id)
}

function printResponse(response: any) {
  // TODO: Print response
  console.log('Print response:', response.id)
}

function deleteResponse(response: any) {
  // TODO: Delete response with confirmation
  console.log('Delete response:', response.id)
}

function exportResponses() {
  // TODO: Export all filtered responses
  console.log('Export all responses')
}

function refreshData() {
  // TODO: Refresh data from API
  console.log('Refresh data')
}

// Load data on mount
onMounted(async () => {
  try {
    // TODO: Replace with actual API calls
    // const [orgsResponse, projectsResponse, formsResponse, responsesResponse] = await Promise.all([
    //   $fetch('/api/v1/organizations'),
    //   $fetch('/api/v1/projects'),
    //   $fetch('/api/v1/forms'),
    //   $fetch('/api/v1/responses')
    // ])
    // organizations.value = orgsResponse
    // projects.value = projectsResponse
    // forms.value = formsResponse
    // responses.value = responsesResponse
  } catch (error) {
    console.error('Failed to fetch data:', error)
  }
})
</script> 