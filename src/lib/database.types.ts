export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export type UserRole = 'job_seeker' | 'recruiter' | 'admin';
export type JobType = 'full_time' | 'part_time' | 'contract' | 'internship';
export type ExperienceLevel = 'entry' | 'mid' | 'senior';
export type JobStatus = 'active' | 'closed' | 'draft';
export type ApplicationStatus = 'pending' | 'reviewed' | 'shortlisted' | 'rejected' | 'accepted';

export interface Database {
  public: {
    Tables: {
      profiles: {
        Row: {
          id: string;
          email: string;
          full_name: string;
          role: UserRole;
          phone: string | null;
          company_name: string | null;
          company_description: string | null;
          resume_url: string | null;
          skills: string[];
          experience_years: number;
          avatar_url: string | null;
          created_at: string;
          updated_at: string;
        };
        Insert: {
          id: string;
          email: string;
          full_name: string;
          role?: UserRole;
          phone?: string | null;
          company_name?: string | null;
          company_description?: string | null;
          resume_url?: string | null;
          skills?: string[];
          experience_years?: number;
          avatar_url?: string | null;
          created_at?: string;
          updated_at?: string;
        };
        Update: {
          id?: string;
          email?: string;
          full_name?: string;
          role?: UserRole;
          phone?: string | null;
          company_name?: string | null;
          company_description?: string | null;
          resume_url?: string | null;
          skills?: string[];
          experience_years?: number;
          avatar_url?: string | null;
          created_at?: string;
          updated_at?: string;
        };
      };
      job_categories: {
        Row: {
          id: string;
          name: string;
          description: string | null;
          created_at: string;
        };
        Insert: {
          id?: string;
          name: string;
          description?: string | null;
          created_at?: string;
        };
        Update: {
          id?: string;
          name?: string;
          description?: string | null;
          created_at?: string;
        };
      };
      jobs: {
        Row: {
          id: string;
          recruiter_id: string;
          title: string;
          description: string;
          company_name: string;
          location: string;
          job_type: JobType;
          experience_level: ExperienceLevel;
          salary_min: number | null;
          salary_max: number | null;
          category_id: string | null;
          skills_required: string[];
          status: JobStatus;
          applications_count: number;
          created_at: string;
          updated_at: string;
        };
        Insert: {
          id?: string;
          recruiter_id: string;
          title: string;
          description: string;
          company_name: string;
          location: string;
          job_type?: JobType;
          experience_level?: ExperienceLevel;
          salary_min?: number | null;
          salary_max?: number | null;
          category_id?: string | null;
          skills_required?: string[];
          status?: JobStatus;
          applications_count?: number;
          created_at?: string;
          updated_at?: string;
        };
        Update: {
          id?: string;
          recruiter_id?: string;
          title?: string;
          description?: string;
          company_name?: string;
          location?: string;
          job_type?: JobType;
          experience_level?: ExperienceLevel;
          salary_min?: number | null;
          salary_max?: number | null;
          category_id?: string | null;
          skills_required?: string[];
          status?: JobStatus;
          applications_count?: number;
          created_at?: string;
          updated_at?: string;
        };
      };
      applications: {
        Row: {
          id: string;
          job_id: string;
          applicant_id: string;
          cover_letter: string | null;
          resume_url: string;
          status: ApplicationStatus;
          created_at: string;
          updated_at: string;
        };
        Insert: {
          id?: string;
          job_id: string;
          applicant_id: string;
          cover_letter?: string | null;
          resume_url: string;
          status?: ApplicationStatus;
          created_at?: string;
          updated_at?: string;
        };
        Update: {
          id?: string;
          job_id?: string;
          applicant_id?: string;
          cover_letter?: string | null;
          resume_url?: string;
          status?: ApplicationStatus;
          created_at?: string;
          updated_at?: string;
        };
      };
    };
  };
}
