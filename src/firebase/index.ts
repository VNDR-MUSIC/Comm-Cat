// This file is the single entrypoint for all Firebase-related functionality.
// It exports everything that other parts of the application need to interact with Firebase.

// Export the Firebase configuration for initialization.
export * from './config';

// Export the core Firebase services and the provider component.
export * from './provider';

// Export the client-side provider for Next.js 'use client' components.
export * from './client-provider';

// Export the non-blocking Firestore update functions.
export * from './non-blocking-updates';

// Export the non-blocking authentication functions.
export * from './non-blocking-login';

// Export the custom error classes and the error emitter.
export * from './errors';
export * from './error-emitter';

// Export the Firestore hooks.
export * from './firestore/use-collection';
export * from './firestore/use-doc';

// Export the main initialization function and the core service instances.
import { initializeApp, getApps, getApp } from 'firebase/app';
import { getAuth } from 'firebase/auth';
import { getFirestore } from 'firebase/firestore';

const firebaseConfig = {
  apiKey: process.env.NEXT_PUBLIC_FIREBASE_API_KEY!,
  authDomain: process.env.NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN!,
  projectId: process.env.NEXT_PUBLIC_FIREBASE_PROJECT_ID!,
  storageBucket: process.env.NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET!,
  messagingSenderId: process.env.NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID!,
  appId: process.env.NEXT_PUBLIC_FIREBASE_APP_ID!,
};

// Initialize Firebase, creating a new app if one doesn't already exist.
const firebaseApp = !getApps().length ? initializeApp(firebaseConfig) : getApp();

export const auth = getAuth(firebaseApp);
export const firestore = getFirestore(firebaseApp);
export default firebaseApp;

// A custom initialization function that can be used for client-side initialization.
export const initializeFirebase = () => {
  const app = !getApps().length ? initializeApp(firebaseConfig) : getApp();
  return {
    firebaseApp: app,
    auth: getAuth(app),
    firestore: getFirestore(app),
  };
};
