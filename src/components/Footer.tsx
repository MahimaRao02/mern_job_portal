export default function Footer() {
  return (
    <footer className="bg-gray-900 text-white">
      <div className="max-w-7xl mx-auto py-12 px-4 sm:px-6 lg:px-8">
        <div className="grid grid-cols-1 md:grid-cols-4 gap-8">
          <div className="col-span-1 md:col-span-2">
            <h3 className="text-xl font-bold mb-4">JobPortal</h3>
            <p className="text-gray-400 mb-4">
              Your gateway to finding the perfect job or the ideal candidate.
              Connect with opportunities that match your skills and aspirations.
            </p>
          </div>
          <div>
            <h4 className="text-lg font-semibold mb-4">For Job Seekers</h4>
            <ul className="space-y-2">
              <li>
                <a href="/jobs" className="text-gray-400 hover:text-white">Browse Jobs</a>
              </li>
              <li>
                <a href="/register" className="text-gray-400 hover:text-white">Create Profile</a>
              </li>
            </ul>
          </div>
          <div>
            <h4 className="text-lg font-semibold mb-4">For Employers</h4>
            <ul className="space-y-2">
              <li>
                <a href="/register" className="text-gray-400 hover:text-white">Post a Job</a>
              </li>
              <li>
                <a href="/login" className="text-gray-400 hover:text-white">Employer Login</a>
              </li>
            </ul>
          </div>
        </div>
        <div className="mt-8 pt-8 border-t border-gray-800 text-center text-gray-400">
          <p>&copy; 2024 JobPortal. All rights reserved.</p>
        </div>
      </div>
    </footer>
  );
}
