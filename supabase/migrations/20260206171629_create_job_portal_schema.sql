/*
  # Job Portal Database Schema

  ## Overview
  Complete database schema for a job portal application with role-based access control.

  ## Tables Created

  ### 1. profiles
  Extended user profile information linked to auth.users
  - `id` (uuid, primary key) - Links to auth.users
  - `email` (text) - User email
  - `full_name` (text) - User's full name
  - `role` (text) - User role: 'job_seeker', 'recruiter', or 'admin'
  - `phone` (text) - Contact phone number
  - `company_name` (text) - Company name (for recruiters)
  - `company_description` (text) - Company description
  - `resume_url` (text) - Resume URL (for job seekers)
  - `skills` (text[]) - Array of skills (for job seekers)
  - `experience_years` (integer) - Years of experience
  - `avatar_url` (text) - Profile picture URL
  - `created_at` (timestamptz) - Account creation timestamp
  - `updated_at` (timestamptz) - Last update timestamp

  ### 2. job_categories
  Categories for organizing jobs
  - `id` (uuid, primary key)
  - `name` (text, unique) - Category name
  - `description` (text) - Category description
  - `created_at` (timestamptz)

  ### 3. jobs
  Job postings created by recruiters
  - `id` (uuid, primary key)
  - `recruiter_id` (uuid) - Foreign key to profiles
  - `title` (text) - Job title
  - `description` (text) - Job description
  - `company_name` (text) - Company name
  - `location` (text) - Job location
  - `job_type` (text) - 'full_time', 'part_time', 'contract', 'internship'
  - `experience_level` (text) - 'entry', 'mid', 'senior'
  - `salary_min` (integer) - Minimum salary
  - `salary_max` (integer) - Maximum salary
  - `category_id` (uuid) - Foreign key to job_categories
  - `skills_required` (text[]) - Required skills array
  - `status` (text) - 'active', 'closed', 'draft'
  - `applications_count` (integer) - Number of applications
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ### 4. applications
  Job applications submitted by job seekers
  - `id` (uuid, primary key)
  - `job_id` (uuid) - Foreign key to jobs
  - `applicant_id` (uuid) - Foreign key to profiles
  - `cover_letter` (text) - Application cover letter
  - `resume_url` (text) - Resume URL for this application
  - `status` (text) - 'pending', 'reviewed', 'shortlisted', 'rejected', 'accepted'
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ## Security
  - Row Level Security (RLS) enabled on all tables
  - Policies for each role with appropriate access controls
  - Job seekers can view jobs and manage their applications
  - Recruiters can manage their job postings and view applications
  - Admins have full access to all data

  ## Indexes
  - Performance indexes on foreign keys and frequently queried columns
*/

-- Create profiles table
CREATE TABLE IF NOT EXISTS profiles (
  id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email text UNIQUE NOT NULL,
  full_name text NOT NULL,
  role text NOT NULL DEFAULT 'job_seeker' CHECK (role IN ('job_seeker', 'recruiter', 'admin')),
  phone text,
  company_name text,
  company_description text,
  resume_url text,
  skills text[] DEFAULT '{}',
  experience_years integer DEFAULT 0,
  avatar_url text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Create job_categories table
CREATE TABLE IF NOT EXISTS job_categories (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text UNIQUE NOT NULL,
  description text,
  created_at timestamptz DEFAULT now()
);

-- Create jobs table
CREATE TABLE IF NOT EXISTS jobs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  recruiter_id uuid REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  title text NOT NULL,
  description text NOT NULL,
  company_name text NOT NULL,
  location text NOT NULL,
  job_type text NOT NULL DEFAULT 'full_time' CHECK (job_type IN ('full_time', 'part_time', 'contract', 'internship')),
  experience_level text NOT NULL DEFAULT 'mid' CHECK (experience_level IN ('entry', 'mid', 'senior')),
  salary_min integer,
  salary_max integer,
  category_id uuid REFERENCES job_categories(id) ON DELETE SET NULL,
  skills_required text[] DEFAULT '{}',
  status text NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'closed', 'draft')),
  applications_count integer DEFAULT 0,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Create applications table
CREATE TABLE IF NOT EXISTS applications (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  job_id uuid REFERENCES jobs(id) ON DELETE CASCADE NOT NULL,
  applicant_id uuid REFERENCES profiles(id) ON DELETE CASCADE NOT NULL,
  cover_letter text,
  resume_url text NOT NULL,
  status text NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'reviewed', 'shortlisted', 'rejected', 'accepted')),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  UNIQUE(job_id, applicant_id)
);

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_profiles_role ON profiles(role);
CREATE INDEX IF NOT EXISTS idx_profiles_email ON profiles(email);
CREATE INDEX IF NOT EXISTS idx_jobs_recruiter ON jobs(recruiter_id);
CREATE INDEX IF NOT EXISTS idx_jobs_category ON jobs(category_id);
CREATE INDEX IF NOT EXISTS idx_jobs_status ON jobs(status);
CREATE INDEX IF NOT EXISTS idx_jobs_created ON jobs(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_applications_job ON applications(job_id);
CREATE INDEX IF NOT EXISTS idx_applications_applicant ON applications(applicant_id);
CREATE INDEX IF NOT EXISTS idx_applications_status ON applications(status);

-- Enable Row Level Security
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE job_categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE jobs ENABLE ROW LEVEL SECURITY;
ALTER TABLE applications ENABLE ROW LEVEL SECURITY;

-- Profiles policies
CREATE POLICY "Public profiles are viewable by everyone"
  ON profiles FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Users can insert their own profile"
  ON profiles FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = id);

CREATE POLICY "Users can update own profile"
  ON profiles FOR UPDATE
  TO authenticated
  USING (auth.uid() = id)
  WITH CHECK (auth.uid() = id);

-- Job categories policies (public read, admin write)
CREATE POLICY "Categories are viewable by everyone"
  ON job_categories FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Only admins can insert categories"
  ON job_categories FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin'
    )
  );

CREATE POLICY "Only admins can update categories"
  ON job_categories FOR UPDATE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin'
    )
  )
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin'
    )
  );

CREATE POLICY "Only admins can delete categories"
  ON job_categories FOR DELETE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin'
    )
  );

-- Jobs policies
CREATE POLICY "Jobs are viewable by everyone"
  ON jobs FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Recruiters can insert their own jobs"
  ON jobs FOR INSERT
  TO authenticated
  WITH CHECK (
    auth.uid() = recruiter_id AND
    EXISTS (
      SELECT 1 FROM profiles WHERE id = auth.uid() AND role IN ('recruiter', 'admin')
    )
  );

CREATE POLICY "Recruiters can update their own jobs"
  ON jobs FOR UPDATE
  TO authenticated
  USING (
    auth.uid() = recruiter_id OR
    EXISTS (
      SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin'
    )
  )
  WITH CHECK (
    auth.uid() = recruiter_id OR
    EXISTS (
      SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin'
    )
  );

CREATE POLICY "Recruiters can delete their own jobs"
  ON jobs FOR DELETE
  TO authenticated
  USING (
    auth.uid() = recruiter_id OR
    EXISTS (
      SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin'
    )
  );

-- Applications policies
CREATE POLICY "Applicants can view their own applications"
  ON applications FOR SELECT
  TO authenticated
  USING (
    auth.uid() = applicant_id OR
    EXISTS (
      SELECT 1 FROM jobs WHERE jobs.id = applications.job_id AND jobs.recruiter_id = auth.uid()
    ) OR
    EXISTS (
      SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin'
    )
  );

CREATE POLICY "Job seekers can insert their own applications"
  ON applications FOR INSERT
  TO authenticated
  WITH CHECK (
    auth.uid() = applicant_id AND
    EXISTS (
      SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'job_seeker'
    )
  );

CREATE POLICY "Applicants can update their own applications"
  ON applications FOR UPDATE
  TO authenticated
  USING (
    auth.uid() = applicant_id OR
    EXISTS (
      SELECT 1 FROM jobs WHERE jobs.id = applications.job_id AND jobs.recruiter_id = auth.uid()
    ) OR
    EXISTS (
      SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin'
    )
  )
  WITH CHECK (
    auth.uid() = applicant_id OR
    EXISTS (
      SELECT 1 FROM jobs WHERE jobs.id = applications.job_id AND jobs.recruiter_id = auth.uid()
    ) OR
    EXISTS (
      SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin'
    )
  );

CREATE POLICY "Applicants can delete their own applications"
  ON applications FOR DELETE
  TO authenticated
  USING (
    auth.uid() = applicant_id OR
    EXISTS (
      SELECT 1 FROM profiles WHERE id = auth.uid() AND role = 'admin'
    )
  );

-- Insert default job categories
INSERT INTO job_categories (name, description) VALUES
  ('Technology', 'Software development, IT, and tech-related positions'),
  ('Marketing', 'Marketing, advertising, and brand management roles'),
  ('Sales', 'Sales, business development, and customer relations'),
  ('Design', 'UI/UX, graphic design, and creative positions'),
  ('Finance', 'Accounting, finance, and investment roles'),
  ('Healthcare', 'Medical, nursing, and healthcare positions'),
  ('Education', 'Teaching, training, and educational roles'),
  ('Engineering', 'Mechanical, civil, electrical, and other engineering'),
  ('Human Resources', 'HR, recruitment, and people operations'),
  ('Operations', 'Operations, logistics, and supply chain management')
ON CONFLICT (name) DO NOTHING;

-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ language 'plpgsql';

-- Create triggers for updated_at
DROP TRIGGER IF EXISTS update_profiles_updated_at ON profiles;
CREATE TRIGGER update_profiles_updated_at
  BEFORE UPDATE ON profiles
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_jobs_updated_at ON jobs;
CREATE TRIGGER update_jobs_updated_at
  BEFORE UPDATE ON jobs
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_applications_updated_at ON applications;
CREATE TRIGGER update_applications_updated_at
  BEFORE UPDATE ON applications
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

-- Function to increment applications count
CREATE OR REPLACE FUNCTION increment_applications_count()
RETURNS TRIGGER AS $$
BEGIN
  UPDATE jobs SET applications_count = applications_count + 1 WHERE id = NEW.job_id;
  RETURN NEW;
END;
$$ language 'plpgsql';

-- Function to decrement applications count
CREATE OR REPLACE FUNCTION decrement_applications_count()
RETURNS TRIGGER AS $$
BEGIN
  UPDATE jobs SET applications_count = applications_count - 1 WHERE id = OLD.job_id;
  RETURN OLD;
END;
$$ language 'plpgsql';

-- Create triggers for application count
DROP TRIGGER IF EXISTS increment_job_applications_count ON applications;
CREATE TRIGGER increment_job_applications_count
  AFTER INSERT ON applications
  FOR EACH ROW
  EXECUTE FUNCTION increment_applications_count();

DROP TRIGGER IF EXISTS decrement_job_applications_count ON applications;
CREATE TRIGGER decrement_job_applications_count
  AFTER DELETE ON applications
  FOR EACH ROW
  EXECUTE FUNCTION decrement_applications_count();
