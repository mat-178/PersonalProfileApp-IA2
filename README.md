# PersonalProfileApp (Individual Assignment 2)

KAMIL (2026521325)

A Java Web application built using Java Servlets, JSP, and Apache Derby (Java DB) via JDBC for managing student profile records.

## Features

- **Profile Registration (index.html):** Collects student details including Full Name, Student ID, Email, Programme, Hobbies, and Self Introduction.
- **Save to Derby DB (ProfileServlet.java):** Connects to PersonalProfileDB using ClientDriver to insert student records into the PROFILES table.
- **View All Profiles (viewProfiles.jsp):** Displays a table of all registered profiles from the database with an Edit button for each record.
- **Search Profiles (viewProfiles.jsp & ProfileServlet.java):** Search profiles by name, student ID, or programme using a search bar.
- **Edit Profile (edit.jsp):** Allows updating existing student profile details by Student ID.

## Files

- ProfileBean.java - Serializable JavaBean with student profile attributes
- ProfileServlet.java - Handles form submission, insert, view, edit, update, and search
- index.html - Profile registration form
- profile.jsp - Profile summary page after submission
- viewProfiles.jsp - View all registered profiles with search
- edit.jsp - Edit existing profile by student ID

## Tech Stack

- Backend: Java Servlet, JSP/JSTL, JDBC
- Database: Apache Derby / Java DB (PersonalProfileDB)
- Server & IDE: GlassFish Server 4.1.1, NetBeans IDE
