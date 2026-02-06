import { AuthProvider } from './contexts/AuthContext';
import { Router, Route } from './components/Router';
import ProtectedRoute from './components/ProtectedRoute';
import Home from './pages/Home';
import Jobs from './pages/Jobs';
import JobDetails from './pages/JobDetails';
import Login from './pages/Login';
import Register from './pages/Register';
import Dashboard from './pages/Dashboard';

function App() {
  return (
    <AuthProvider>
      <Router>
        <Route path="/" element={<Home />} />
        <Route path="/jobs" element={<Jobs />} />
        <Route path="/login" element={<Login />} />
        <Route path="/register" element={<Register />} />
        <Route
          path="/dashboard"
          element={
            <ProtectedRoute>
              <Dashboard />
            </ProtectedRoute>
          }
        />
        {window.location.pathname.startsWith('/jobs/') && (
          <ProtectedRoute>
            <JobDetails />
          </ProtectedRoute>
        )}
      </Router>
    </AuthProvider>
  );
}

export default App;
