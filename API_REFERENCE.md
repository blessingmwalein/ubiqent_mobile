# API Reference - UbiQ Entertainment

## Base URL
```
https://api.ubiq-ent.com/api
```

## Authentication

All authenticated endpoints require Bearer token in header:
```
Authorization: Bearer {access_token}
```

---

## 🔐 Authentication Endpoints

### Register
```http
POST /auth/register
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123",
  "password_confirmation": "password123",
  "device_name": "Flutter App"
}

Response: 200 OK
{
  "access_token": "token_here",
  "token_type": "Bearer",
  "expires_in": 3600,
  "user": { User Object }
}
```

### Login
```http
POST /auth/login
Content-Type: application/json

{
  "email": "john@example.com",
  "password": "password123",
  "device_name": "Flutter App"
}

Response: 200 OK
{
  "access_token": "token_here",
  "token_type": "Bearer",
  "expires_in": 3600,
  "user": { User Object }
}
```

### Social Login
```http
POST /auth/login/social
Content-Type: application/json

{
  "provider": "google",
  "access_token": "social_provider_token",
  "device_name": "Flutter App"
}

Response: 200 OK
{
  "access_token": "token_here",
  "token_type": "Bearer",
  "user": { User Object }
}
```

### Logout
```http
POST /auth/logout
Authorization: Bearer {token}

Response: 200 OK
{
  "message": "Logged out successfully"
}
```

### Get Current User
```http
GET /auth/me
Authorization: Bearer {token}

Response: 200 OK
{
  "id": 1,
  "name": "John Doe",
  "email": "john@example.com",
  "role": "customer",
  "onboarding_completed": true,
  ...
}
```

### Forgot Password
```http
POST /auth/forgot-password
Content-Type: application/json

{
  "email": "john@example.com"
}

Response: 200 OK
{
  "message": "Password reset link sent"
}
```

### Reset Password
```http
POST /auth/reset-password
Content-Type: application/json

{
  "email": "john@example.com",
  "password": "newpassword123",
  "password_confirmation": "newpassword123",
  "token": "reset_token_from_email"
}

Response: 200 OK
{
  "message": "Password reset successfully"
}
```

---

## 👤 Profile Endpoints

### Get All Profiles
```http
GET /profiles
Authorization: Bearer {token}

Response: 200 OK
{
  "data": [
    {
      "uuid": "profile-uuid",
      "account_id": "account-uuid",
      "name": "John",
      "avatar_url": "https://...",
      "maturity_rating": "all",
      "is_primary": true,
      "is_kids": false,
      "pin_enabled": false,
      "interests": [...]
    }
  ]
}
```

### Get Profile Details
```http
GET /profiles/{uuid}
Authorization: Bearer {token}

Response: 200 OK
{
  "uuid": "profile-uuid",
  "name": "John",
  ...
}
```

### Create Profile
```http
POST /profiles
Authorization: Bearer {token}
Content-Type: application/json

{
  "name": "Kids Profile",
  "maturity_rating": "pg",
  "is_kids": true,
  "avatar_url": "https://...",
  "pin": "1234"
}

Response: 201 Created
{
  "uuid": "new-profile-uuid",
  "name": "Kids Profile",
  ...
}
```

### Update Profile
```http
PUT /profiles/{uuid}
Authorization: Bearer {token}
Content-Type: application/json

{
  "name": "Updated Name",
  "avatar_url": "https://..."
}

Response: 200 OK
{
  "uuid": "profile-uuid",
  "name": "Updated Name",
  ...
}
```

### Delete Profile
```http
DELETE /profiles/{uuid}
Authorization: Bearer {token}

Response: 204 No Content
```

### Switch Profile
```http
POST /profiles/{uuid}/switch
Authorization: Bearer {token}
Content-Type: application/json

{
  "pin": "1234"  // Optional, only if PIN enabled
}

Response: 200 OK
{
  "uuid": "profile-uuid",
  "name": "Profile Name",
  ...
}
```

### Get Profile Statistics
```http
GET /profiles/{uuid}/statistics
Authorization: Bearer {token}

Response: 200 OK
{
  "total_watch_time": 12345,
  "favorite_genres": ["Action", "Drama"],
  "total_content_watched": 45,
  ...
}
```

---

## 🎬 Content Endpoints

### Get All Content
```http
GET /content?page=1&per_page=20
Authorization: Bearer {token} (optional)

Response: 200 OK
{
  "data": [
    {
      "uuid": "content-uuid",
      "type": "movie",
      "title": "Movie Title",
      "description": "...",
      "poster_url": "https://...",
      "backdrop_url": "https://...",
      "genre": "Action",
      "maturity_rating": "pg13",
      "duration_seconds": 7200,
      "views_count": 1000,
      "is_favorite": false,
      "watch_progress": 0.5,
      ...
    }
  ],
  "meta": {
    "current_page": 1,
    "total": 100
  }
}
```

### Get Content Detail
```http
GET /content/{uuid}
Authorization: Bearer {token} (optional)

Response: 200 OK
{
  "uuid": "content-uuid",
  "title": "Movie Title",
  "description": "Full description...",
  "video_assets": [...],
  "category": {...},
  ...
}
```

### Get Featured Content
```http
GET /content/featured

Response: 200 OK
{
  "data": [...]
}
```

### Get Trending Content
```http
GET /content/trending

Response: 200 OK
{
  "data": [...]
}
```

### Get Most Viewed
```http
GET /content/most-viewed

Response: 200 OK
{
  "data": [...]
}
```

### Get Recently Added
```http
GET /content/recently-added

Response: 200 OK
{
  "data": [...]
}
```

### Get New Releases
```http
GET /content/new-releases

Response: 200 OK
{
  "data": [...]
}
```

### Get Recommendations
```http
GET /content/recommendations
Authorization: Bearer {token}

Response: 200 OK
{
  "data": [...]
}
```

### Search Content
```http
GET /content/search?q=action

Response: 200 OK
{
  "data": [...]
}
```

### Get Content by Category
```http
GET /content/category/{categoryId}

Response: 200 OK
{
  "data": [...]
}
```

### Get Content by Genre
```http
GET /content/genre/{slug}

Response: 200 OK
{
  "data": [...]
}
```

### Get Content by Type
```http
GET /content/type/{type}  // type: movie or show

Response: 200 OK
{
  "data": [...]
}
```

### Get Similar Content
```http
GET /content/{uuid}/similar

Response: 200 OK
{
  "data": [...]
}
```

---

## 📺 Shows & Episodes

### Get Show Details
```http
GET /shows/{uuid}

Response: 200 OK
{
  "uuid": "show-uuid",
  "content_item_id": "content-uuid",
  "total_seasons": 3,
  "total_episodes": 30,
  "status": "ongoing",
  "seasons": [...]
}
```

### Get Show Seasons
```http
GET /shows/{uuid}/seasons

Response: 200 OK
{
  "data": [
    {
      "uuid": "season-uuid",
      "season_number": 1,
      "episode_count": 10,
      "episodes": [...]
    }
  ]
}
```

### Get Specific Season
```http
GET /shows/{showUuid}/seasons/{seasonNumber}

Response: 200 OK
{
  "uuid": "season-uuid",
  "season_number": 1,
  "episodes": [...]
}
```

### Get Episode Details
```http
GET /episodes/{uuid}

Response: 200 OK
{
  "uuid": "episode-uuid",
  "episode_number": 1,
  "title": "Episode Title",
  "description": "...",
  "duration_minutes": 45,
  "video_assets": [...],
  "watch_progress": {...}
}
```

### Get Next Episode
```http
GET /episodes/{uuid}/next

Response: 200 OK
{
  "uuid": "next-episode-uuid",
  ...
}
```

---

## 🎥 Playback Endpoints

### Request Playback Token
```http
POST /playback/token
Authorization: Bearer {token}
Content-Type: application/json

{
  "content_id": "content-uuid",
  "episode_id": "episode-uuid",  // Optional, for shows
  "profile_id": "profile-uuid",
  "quality": "1080p"  // Optional
}

Response: 200 OK
{
  "token": "playback-token",
  "stream_url": "https://...",
  "hls_url": "https://.../manifest.m3u8",
  "expires_at": "2024-01-01T12:00:00Z",
  "content_id": "content-uuid"
}
```

### Get HLS Manifest
```http
GET /playback/hls/{token}
Authorization: Bearer {token}

Response: 200 OK
{
  "hls_url": "https://.../manifest.m3u8"
}
```

### Update Playback Progress
```http
POST /playback/progress
Authorization: Bearer {token}
Content-Type: application/json

{
  "content_id": "content-uuid",
  "episode_id": "episode-uuid",  // Optional
  "profile_id": "profile-uuid",
  "progress_seconds": 1234,
  "duration_seconds": 7200
}

Response: 200 OK
{
  "message": "Progress updated"
}
```

### Get Resume Position
```http
GET /playback/resume/{contentId}/{profileId}
Authorization: Bearer {token}

Response: 200 OK
{
  "progress_seconds": 1234,
  "duration_seconds": 7200,
  "progress_percentage": 0.17
}
```

---

## ❤️ Favorites Endpoints

### Get Favorites
```http
GET /favorites
Authorization: Bearer {token}

Response: 200 OK
{
  "data": [...]
}
```

### Toggle Favorite
```http
POST /favorites/{contentId}/toggle
Authorization: Bearer {token}

Response: 200 OK
{
  "is_favorite": true,
  "message": "Added to favorites"
}
```

---

## 📜 Watch History

### Get Continue Watching
```http
GET /continue-watching
Authorization: Bearer {token}

Response: 200 OK
{
  "data": [...]
}
```

### Get Recently Watched
```http
GET /recently-watched
Authorization: Bearer {token}

Response: 200 OK
{
  "data": [...]
}
```

---

## 📦 Packages & Subscriptions

### Get All Packages
```http
GET /packages

Response: 200 OK
{
  "data": [
    {
      "uuid": "package-uuid",
      "key": "premium",
      "title": "Premium Plan",
      "price_monthly": 9.99,
      "price_yearly": 99.99,
      "max_profiles": 5,
      "max_devices": 4,
      "max_quality": "1080p",
      "features": [...]
    }
  ]
}
```

### Get Package Details
```http
GET /packages/{uuid}

Response: 200 OK
{
  "uuid": "package-uuid",
  "title": "Premium Plan",
  ...
}
```

### Subscribe
```http
POST /subscriptions
Authorization: Bearer {token}
Content-Type: application/json

{
  "package_id": "package-uuid",
  "billing_cycle": "monthly",
  "payment_method": "card"
}

Response: 201 Created
{
  "uuid": "subscription-uuid",
  "status": "active",
  ...
}
```

### Get Subscriptions
```http
GET /subscriptions
Authorization: Bearer {token}

Response: 200 OK
{
  "data": [...]
}
```

---

## 📂 Categories

### Get All Categories
```http
GET /categories

Response: 200 OK
{
  "data": [
    {
      "id": 1,
      "name": "Action",
      "slug": "action",
      "icon": "https://...",
      "is_active": true
    }
  ]
}
```

---

## 🎯 Interests

### Get All Interests
```http
GET /interests

Response: 200 OK
{
  "data": [
    {
      "id": 1,
      "name": "Action",
      "slug": "action",
      "icon": "https://..."
    }
  ]
}
```

---

## 📱 Device Management

### Register Device
```http
POST /devices/register
Authorization: Bearer {token}
Content-Type: application/json

{
  "device_name": "iPhone 13",
  "device_type": "mobile",
  "device_id": "unique-device-id"
}

Response: 201 Created
{
  "uuid": "device-uuid",
  "device_name": "iPhone 13",
  "is_verified": true
}
```

### Get All Devices
```http
GET /devices
Authorization: Bearer {token}

Response: 200 OK
{
  "data": [...]
}
```

### Logout Device
```http
POST /devices/logout
Authorization: Bearer {token}
Content-Type: application/json

{
  "device_uuid": "device-uuid"
}

Response: 200 OK
{
  "message": "Device logged out"
}
```

---

## 🔄 Error Responses

### 400 Bad Request
```json
{
  "message": "Invalid request data"
}
```

### 401 Unauthorized
```json
{
  "message": "Unauthenticated"
}
```

### 404 Not Found
```json
{
  "message": "Resource not found"
}
```

### 422 Validation Error
```json
{
  "message": "The given data was invalid",
  "errors": {
    "email": ["The email field is required"],
    "password": ["The password must be at least 6 characters"]
  }
}
```

### 500 Server Error
```json
{
  "message": "Internal server error"
}
```

---

## 📝 Notes

- All timestamps are in ISO 8601 format (UTC)
- Pagination uses `page` and `per_page` query parameters
- Default `per_page` is 20, max is 50
- UUIDs are used for all resource identifiers
- Bearer token expires after 1 hour (configurable)
- Rate limiting: 60 requests per minute per IP

---

**API Version**: 1.0
**Last Updated**: December 2024
