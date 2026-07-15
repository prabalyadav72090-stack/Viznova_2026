# Viznova — Google Play Data Safety Checklist

## Data Types Collected

| Data Type | Collected? | Shared? | Purpose | Optional? |
|-----------|-----------|---------|---------|-----------|
| Name | Yes | No | Account | No |
| Email Address | Yes | No | Account, Notifications | No |
| User ID | Yes | No | Account | No |
| Profile Info (bio, avatar) | Yes | Yes (public profile) | Functionality | Yes |
| Messages | Yes | No (only between users) | App Functionality | No |
| Purchase History | Yes | No | Orders, Invoices | No |
| Financial Info (payment method) | No (handled by gateway) | No | — | — |
| Device ID | Yes | No | Analytics, Security | No |
| App Interactions | Yes | No | App improvement | No |
| Crash Logs | Yes | No | Bug fixes | No |

## Data Security

| Practice | Status |
|----------|--------|
| Data encrypted in transit | Yes (TLS 1.3) |
| Data encrypted at rest | Yes (AES-256) |
| Users can request data deletion | Yes |
| Deletion takes less than 30 days | Yes |

## Play Store Answers

**"Does your app collect or share any of the required user data types?"**
Answer: YES

**"Is all of the user data collected by your app encrypted in transit?"**
Answer: YES

**"Do you provide a way for users to request that their data is deleted?"**
Answer: YES

## How to Fill Data Safety Form

1. Go to Play Console > Your App > Policy > Data Safety
2. For each data type above, select Yes/No
3. For security questions, all answers are YES
4. Privacy Policy URL: https://YOUR-NETLIFY-URL/privacy.html
