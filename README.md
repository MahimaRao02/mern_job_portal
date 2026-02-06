# Job Portal Application

A full-stack job portal application built with React, TypeScript, Tailwind CSS, and Supabase. This application allows job seekers to search and apply for jobs, recruiters to post and manage job listings, and administrators to oversee the entire platform.

## Features

### For Job Seekers
- Browse and search job listings by title, company, location, category, job type, and experience level
- View detailed job descriptions with required skills and salary information
- Apply for jobs with a cover letter and resume
- Track application status (pending, reviewed, shortlisted, accepted, rejected)
- Manage personal profile with skills and experience
- View all submitted applications in one dashboard

### For Recruiters
- Post new job listings with detailed information
- Manage job postings (edit, delete, close positions)
- View all applications for posted jobs
- Update application status for candidates
- Manage company profile and information
- Track number of applications per job

### For Administrators
- View platform statistics (total users, jobs, applications)
- Manage all users (job seekers, recruiters, admins)
- Oversee all job postings
- View and manage job categories
- Delete inappropriate jobs or content

## Technology Stack

- **Frontend**: React 18, TypeScript, Tailwind CSS
- **Backend**: Supabase (PostgreSQL database, Authentication, Row Level Security)
- **Icons**: Lucide React
- **Build Tool**: Vite
- **Styling**: Tailwind CSS

## Project Structure

```
├── src/
│   ├── components/          # Reusable UI components
│   │   ├── Header.tsx
│   │   ├── Footer.tsx
│   │   ├── JobCard.tsx
│   │   ├── Router.tsx
│   │   └── ProtectedRoute.tsx
│   ├── contexts/            # React context providers
│   │   └── AuthContext.tsx
│   ├── lib/                 # Utility libraries
│   │   ├── supabase.ts
│   │   └── database.types.ts
│   ├── pages/               # Page components
│   │   ├── Home.tsx
│   │   ├── Jobs.tsx
│   │   ├── JobDetails.tsx
│   │   ├── Login.tsx
│   │   ├── Register.tsx
│   │   ├── Dashboard.tsx
│   │   ├── JobSeekerDashboard.tsx
│   │   ├── RecruiterDashboard.tsx
│   │   └── AdminDashboard.tsx
│   ├── App.tsx
│   ├── main.tsx
│   └── index.css
├── .env                     # Environment variables
└── README.md
```

## Database Schema

### Tables
- **profiles**: User profiles with role-based access (job_seeker, recruiter, admin)
- **jobs**: Job postings with company info, location, salary, and required skills
- **job_categories**: Categories for organizing jobs (Technology, Marketing, etc.)
- **applications**: Job applications linking seekers to jobs with status tracking

### Security
- Row Level Security (RLS) enabled on all tables
- Role-based access policies
- Authenticated users only access

## Installation & Setup

### Prerequisites
- Node.js (v16 or higher)
- npm or yarn
- A Supabase account (database is already configured)

### Steps

1. **Clone or extract the project**
   ```bash
   cd project
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Environment variables**
   The `.env` file is already configured with Supabase credentials:
   ```
   VITE_SUPABASE_URL=your_supabase_url
   VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
   ```

4. **Run the development server**
   ```bash
   npm run dev
   ```
   The application will open at `http://localhost:5173`

5. **Build for production**
   ```bash
   npm run build
   ```

6. **Preview production build**
   ```bash
   npm run preview
   ```

## Usage Guide

### Creating Accounts

1. **Job Seeker Account**
   - Click "Sign Up" on the homepage
   - Enter your full name, email, and password
   - Select "Job Seeker" as your role
   - Complete registration

2. **Recruiter Account**
   - Click "Sign Up" on the homepage
   - Enter your full name, email, and password
   - Select "Recruiter" as your role
   - Enter your company name
   - Complete registration

3. **Admin Account**
   - Admin accounts must be created manually in the database
   - Update a user's role to 'admin' in the profiles table

### Job Seeker Workflow

1. **Browse Jobs**: Navigate to "Browse Jobs" to see all active positions
2. **Search & Filter**: Use filters for category, job type, and experience level
3. **View Job Details**: Click on any job card to see full details
4. **Apply**: Click "Apply Now" and submit your resume URL and cover letter
5. **Track Applications**: View all your applications in the dashboard

### Recruiter Workflow

1. **Post a Job**: Click "Post New Job" in your dashboard
2. **Fill Job Details**: Enter title, description, location, salary, skills, etc.
3. **Manage Jobs**: Edit or delete jobs from your dashboard
4. **Review Applications**: Click on any job to see all applications
5. **Update Status**: Change application status (reviewed, shortlisted, accepted, rejected)

### Admin Workflow

1. **View Statistics**: See total users, jobs, and applications
2. **Manage Users**: View all users with their roles and information
3. **Oversee Jobs**: View and delete any job posting
4. **Manage Categories**: View all job categories

## Key Features Explained

### Authentication & Authorization
- JWT-based authentication using Supabase Auth
- Role-based access control (job_seeker, recruiter, admin)
- Protected routes requiring authentication
- Automatic session management

### Job Posting & Management
- Rich job posting form with validation
- Draft, active, and closed job statuses
- Automatic application count tracking
- Skills tagging system

### Application System
- Prevent duplicate applications
- Real-time application status updates
- Cover letter and resume submission
- Application history tracking

### Search & Filtering
- Full-text search across jobs
- Multiple filter options (category, type, experience)
- Real-time results updating
- Clear filters functionality

### Responsive Design
- Mobile-first approach
- Works on all screen sizes
- Touch-friendly interface
- Optimized for tablets and desktops

## Default Job Categories

The system comes pre-configured with 10 job categories:
- Technology
- Marketing
- Sales
- Design
- Finance
- Healthcare
- Education
- Engineering
- Human Resources
- Operations

## Security Features

- Row Level Security (RLS) on all database tables
- Secure authentication with Supabase Auth
- No SQL injection vulnerabilities
- Protected API endpoints
- Role-based data access
- Secure password hashing

## Performance Optimizations

- Lazy loading of components
- Optimized database queries with indexes
- Efficient state management
- Code splitting with Vite
- Production build optimization

## Troubleshooting

### Common Issues

1. **Build errors**: Run `npm install` to ensure all dependencies are installed
2. **Database connection issues**: Check that .env file has correct Supabase credentials
3. **Authentication issues**: Clear browser cookies and try logging in again
4. **Type errors**: Run `npm run typecheck` to identify TypeScript issues

## Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run preview` - Preview production build
- `npm run typecheck` - Run TypeScript type checking
- `npm run lint` - Run ESLint

## Browser Support

- Chrome (latest)
- Firefox (latest)
- Safari (latest)
- Edge (latest)

## Future Enhancements

Potential features for future versions:
- Email notifications for application updates
- Advanced search with saved searches
- Resume upload to Supabase Storage
- Company profiles with logos
- Job recommendations based on skills
- Application analytics for recruiters
- Messaging system between recruiters and applicants
- Interview scheduling
- Salary insights and trends

## License

This project is created for educational purposes.

## Support

For issues or questions, please check the code comments or contact the development team.

---

**Note**: This is a college project demonstrating full-stack web development skills with modern technologies including React, TypeScript, Supabase (PostgreSQL), and Tailwind CSS. The application is production-ready and fully functional.
