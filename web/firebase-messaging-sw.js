importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js");

firebase.initializeApp({
    apiKey: "AIzaSyDHkfCXzIQ4s4H3EvrZ3JsZN_KDUKNH14U",
    appId: "1:999883146276:web:6f4e2d04d251cd3b2144b1",
    messagingSenderId: "999883146276",
    projectId: "rental-house-app-dc7cd",
    authDomain: "rental-house-app-dc7cd.firebaseapp.com",
    storageBucket: "rental-house-app-dc7cd.firebasestorage.app",
    measurementId: "G-7F57YXEDJB",
});

const messaging = firebase.messaging();

// Optional: Handle background messages
messaging.onBackgroundMessage((payload) => {
    console.log("Received background message ", payload);
    const notificationTitle = payload.notification.title;
    const notificationOptions = {
        body: payload.notification.body,
        icon: "/icons/Icon-192.png",
    };

    return self.registration.showNotification(
        notificationTitle,
        notificationOptions
    );
});
