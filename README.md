# Access Management System (AMS)

A REST-based access management system built with Go, Gin, and PostgreSQL.

## Features

- User authentication with JWT tokens
- Folder and file management
- Role-Based Access Control (RBAC) with three roles:
  - Admin: Full control over folder and its contents
  - Editor: Can create, read, update, and delete files
  - Viewer: Can only view files
- .txt file support
- Access control and revocation

## Prerequisites

- Go 1.21 or higher
- PostgreSQL
- Git

## Setup

1. Clone the repository
2. Create a PostgreSQL database named `ams`
3. Update the database connection string in `config/database.go` if needed
4. Install dependencies:
   ```bash
   go mod tidy
   ```
5. Run the application:
   ```bash
   go run main.go
   ```

The server will start on `http://localhost:8080`

## API Endpoints

### Authentication

### POST `/api/auth/signup`
Register a new user account.

### POST `/api/auth/login`
Login and receive JWT token.

---

## Protected Auth Routes (Requires Authentication)

### GET `/api/auth/profile`
Get authenticated user's profile.

### POST `/api/auth/logout`
Logout current user.

---

## Folders

### Folder Management (All require Authentication)

- **POST** `/api/folders` - Create a new folder
- **GET** `/api/folders` - List all accessible folders for authenticated user
- **GET** `/api/folders/:folderID` - Get specific folder details (Requires **Viewer** role)
- **PUT** `/api/folders/:folderID` - Update folder details (Requires **Editor** role)
- **DELETE** `/api/folders/:folderID` - Delete folder and its contents (Requires **Admin** role)

### Folder Metadata & Access Control

- **GET** `/api/folders/:folderID/metadata` - Get folder metadata (admin, permissions, creation date)
- **PUT** `/api/folders/:folderID/access` - Update user access permissions for folder (Requires **Admin** role)
- **DELETE** `/api/folders/:folderID/access` - Revoke user access permissions for folder (Requires **Admin** role)

---

## Files in Folders

- **POST** `/api/folders/:folderID/files` - Create a new file in specified folder (Requires **Editor** role)
- **GET** `/api/folders/:folderID/files` - List all files in folder (Requires **Viewer** role)

---

## Files

### File Operations (All require Authentication + Role-based Access)

- **GET** `/api/files/:folderID/:fileID` - Get file details and content (Requires **Viewer** role)
- **PUT** `/api/files/:folderID/:fileID` - Update file name and/or content (Requires **Editor** role)
- **DELETE** `/api/files/:folderID/:fileID` - Delete specific file (Requires **Admin** role)

## Authentication

Include the JWT token in the Authorization header for protected endpoints:
```
Authorization: Bearer <your-token>
```
