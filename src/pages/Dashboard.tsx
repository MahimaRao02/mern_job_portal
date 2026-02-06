import { useAuth } from '../contexts/AuthContext';
import JobSeekerDashboard from './JobSeekerDashboard';
import RecruiterDashboard from './RecruiterDashboard';
import AdminDashboard from './AdminDashboard';

export default function Dashboard() {
  const { profile } = useAuth();

  if (!profile) {
    return (
      <div className="min-h-screen flex items-center justify-center">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600"></div>
      </div>
    );
  }

  if (profile.role === 'admin') {
    return <AdminDashboard />;
  }

  if (profile.role === 'recruiter') {
    return <RecruiterDashboard />;
  }

  return <JobSeekerDashboard />;
}
