# Tourist Homestay & Local Guide Platform

A full-stack web application connecting tourists with homestay hosts and local guides.

---

## Tech Stack
- **Backend**: Spring Boot 3.2 (Java 17), Spring Security + JWT, Spring Data JPA
- **Frontend**: React 18, React Router v6, Axios
- **Database**: MySQL 8

---

## Project Structure

```
homestay-platform/
├── backend/
│   ├── pom.xml
│   └── src/main/java/com/homestay/
│       ├── HomestayApplication.java
│       ├── config/          # SecurityConfig, WebMvcConfig
│       ├── controller/      # AuthController, HomestayController, BookingController...
│       ├── dto/             # AuthDto, HomestayDto, BookingDto...
│       ├── entity/          # User, Homestay, Booking, Review, TouristPlace, Wishlist, Report
│       ├── exception/       # GlobalExceptionHandler, custom exceptions
│       ├── repository/      # JPA repositories
│       ├── security/        # JwtUtil, JwtFilter, CustomUserDetailsService
│       └── service/         # AuthService, HomestayService, BookingService...
├── frontend/
│   ├── package.json
│   └── src/
│       ├── api/             # axios.js, services.js
│       ├── components/      # Navbar, HomestayCard
│       ├── context/         # AuthContext
│       └── pages/
│           ├── admin/       # AdminDashboard, AdminUsers, AdminListings, AdminReports
│           ├── host/        # HostDashboard, HostListings, HostBookings
│           ├── tourist/     # HomestayList, HomestayDetail, MyBookings, Wishlist, TouristPlaces
│           └── guide/       # GuideDashboard, GuidePlaces
└── database/
    └── schema.sql
```

---

## Setup Instructions

### Prerequisites
- Java 17+
- Node.js 18+
- MySQL 8+
- Maven 3.8+

---

### Step 1: Database Setup

```sql
-- Run in MySQL client or Workbench
source C:/homestay-platform/database/schema.sql
```

Or manually:
```sql
CREATE DATABASE homestay_db;
```

---

### Step 2: Backend Setup

1. Update DB credentials in `backend/src/main/resources/application.properties`:
```properties
spring.datasource.username=your_mysql_username
spring.datasource.password=your_mysql_password
```

2. Build and run:
```bash
cd C:/homestay-platform/backend
mvn clean install
mvn spring-boot:run
```

Backend runs at: **http://localhost:8080**

---

### Step 3: Frontend Setup

```bash
cd C:/homestay-platform/frontend
npm install
npm start
```

Frontend runs at: **http://localhost:3000**

---

## Demo Accounts

All accounts use password: **password**

| Role    | Email                    |
|---------|--------------------------|
| Admin   | admin@homestay.com       |
| Host    | host@homestay.com        |
| Tourist | tourist@homestay.com     |
| Guide   | guide@homestay.com       |

---

## API Endpoints

### Auth
| Method | Endpoint             | Description        |
|--------|----------------------|--------------------|
| POST   | /api/auth/register   | Register user      |
| POST   | /api/auth/login      | Login              |

### Homestays
| Method | Endpoint                        | Role    | Description              |
|--------|---------------------------------|---------|--------------------------|
| GET    | /api/homestays                  | All     | Search/filter homestays  |
| GET    | /api/homestays/{id}             | All     | Get homestay details     |
| POST   | /api/homestays                  | HOST    | Create listing           |
| PUT    | /api/homestays/{id}             | HOST    | Update listing           |
| DELETE | /api/homestays/{id}             | HOST    | Delete listing           |
| GET    | /api/homestays/my-listings      | HOST    | Get own listings         |
| POST   | /api/homestays/{id}/upload-image| HOST    | Upload image             |
| PATCH  | /api/homestays/{id}/status      | ADMIN   | Approve/reject listing   |

### Bookings
| Method | Endpoint                    | Role         | Description           |
|--------|-----------------------------|--------------|-----------------------|
| POST   | /api/bookings               | TOURIST      | Create booking        |
| GET    | /api/bookings/my-bookings   | TOURIST      | Get my bookings       |
| GET    | /api/bookings/host-bookings | HOST         | Get bookings for host |
| GET    | /api/bookings               | ADMIN        | Get all bookings      |
| PATCH  | /api/bookings/{id}/status   | HOST/TOURIST | Update booking status |

### Reviews
| Method | Endpoint                        | Role    | Description         |
|--------|---------------------------------|---------|---------------------|
| POST   | /api/reviews                    | TOURIST | Add review          |
| GET    | /api/reviews/homestay/{id}      | All     | Get homestay reviews|

### Tourist Places
| Method | Endpoint              | Role  | Description          |
|--------|-----------------------|-------|----------------------|
| GET    | /api/places           | All   | Get all places       |
| GET    | /api/places/nearby    | All   | Get nearby places    |
| POST   | /api/places           | GUIDE | Add place            |
| PUT    | /api/places/{id}      | GUIDE | Update place         |
| DELETE | /api/places/{id}      | GUIDE | Delete place         |
| GET    | /api/places/my-places | GUIDE | Get guide's places   |

### Wishlist
| Method | Endpoint              | Role    | Description          |
|--------|-----------------------|---------|----------------------|
| POST   | /api/wishlist/{id}    | TOURIST | Add to wishlist      |
| DELETE | /api/wishlist/{id}    | TOURIST | Remove from wishlist |
| GET    | /api/wishlist         | TOURIST | Get wishlist         |

### Admin
| Method | Endpoint                          | Role  | Description           |
|--------|-----------------------------------|-------|-----------------------|
| GET    | /api/admin/dashboard              | ADMIN | Get dashboard stats   |
| GET    | /api/admin/users                  | ADMIN | Get all users         |
| DELETE | /api/admin/users/{id}             | ADMIN | Delete user           |
| PATCH  | /api/admin/users/{id}/toggle-status| ADMIN| Toggle user status   |
| GET    | /api/admin/reports                | ADMIN | Get all reports       |
| PATCH  | /api/admin/reports/{id}/status    | ADMIN | Update report status  |

### Reports
| Method | Endpoint      | Role | Description      |
|--------|---------------|------|------------------|
| POST   | /api/reports  | Any  | Submit a report  |

---

## Key Features

- **JWT Authentication** with role-based access control
- **Double-booking prevention** via date overlap query
- **Haversine formula** for nearby places distance calculation
- **Average rating** auto-calculated from reviews
- **Image upload** with multipart support
- **Global exception handling** with structured error responses
- **Input validation** on all request DTOs
