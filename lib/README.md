# UCAB - Taxi Booking Application

## Problem Statement
In many urban areas, finding reliable transportation that matches specific user needs (like vehicle type or booking duration) can be challenging. Existing solutions often lack transparency regarding driver availability, vehicle details, or secure verification methods for ride commencement and completion.

## Description
UCAB is a Flutter-based taxi booking application that connects users with drivers in real-time. It utilizes MongoDB for data storage and geolocation services for tracking. The app provides distinct interfaces for users and drivers, allowing users to book specific vehicle types for set durations and drivers to manage their availability. Security is enhanced through OTP verification for both starting and ending rides, and quality is maintained through a mutual rating system.

## Features

### User Features
- **Sign Up/Sign In:** Secure account creation.
- **Book a Taxi:** Select specific taxi models (Sedan, SUV, etc.), booking duration, and start time.
- **OTP Verification:** View Start and End OTPs to securely verify rides with the driver.
- **Live Location:** Access the driver's exact location via Google Maps link.
- **History & Ratings:** View past bookings and rate drivers.

### Driver Features
- **Profile Management:** Input vehicle details (Model, Name, Color).
- **Availability Toggle:** Switch online/offline to control incoming bookings.
- **Ride Management:** Verify Start and End OTPs to manage ride status.
- **Location Sharing:** Share location with users upon booking.
- **History & Ratings:** View ride history and rate users.