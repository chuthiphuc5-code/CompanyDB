CREATE DATABASE CompanyDB;

CREATE TABLE Departments (
     department_id SERIAL PRIMARY KEY,
     department_name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE Projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  start_date DATE NOT NULL,
  end_date DATE,
  CONSTRAINT chk_project_dates CHECK (end_date >= start_date OR end_date IS NULL)
);

CREATE TABLE Employees (
   emp_id SERIAL PRIMARY KEY,
   name VARCHAR(255) NOT NULL,
   dob DATE,
   department_id INT,

   CONSTRAINT fk_employees_departments FOREIGN KEY (department_id)
    REFERENCES Departments(department_id)
    ON DELETE SET NULL
);

CREATE TABLE EmployeeProjects (
  emp_id INT,
  project_id INT,

  PRIMARY KEY (emp_id, project_id),


  CONSTRAINT fk_ep_employees FOREIGN KEY (emp_id)
      REFERENCES Employees(emp_id)
      ON DELETE CASCADE,

  CONSTRAINT fk_ep_projects FOREIGN KEY (project_id)
      REFERENCES Projects(project_id)
      ON DELETE CASCADE
);