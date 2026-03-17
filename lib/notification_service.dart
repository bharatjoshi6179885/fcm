import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  final _messaging = FirebaseMessaging.instance;
  final _localNotifications = FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    ///request permission
    await requestPermission();

    ///build msg handlers
    msgHandlers();
  }

  Future<void> requestPermission() async {
   var settings = await _messaging.requestPermission(
     alert: true,
     badge: true,
     sound: true,
     provisional: false
   );

   print("Permission status: ${settings.authorizationStatus}");
  }


  Future<void> msgHandlers() async {

    FirebaseMessaging.onMessage.listen((message){
      ///show notification
      showNotification(message);
    });

    FirebaseMessaging.onMessageOpenedApp.listen(onHandleBackgroundMessage);

    var initialmsg = await _messaging.getInitialMessage();

    if(initialmsg != null){
      onHandleBackgroundMessage(initialmsg);
    }


  }

  static Future<void> onHandleBackgroundMessage(RemoteMessage remoteMsg) async{
    ///on tap of message
    print("Notification tapped!!");
    if(remoteMsg.data[""]==""){}

  }


  showNotification(RemoteMessage message){
    print("Message received: ${message.messageId}");

    RemoteNotification? remoteNotification = message.notification;
    AndroidNotification? androidNotification = message.notification?.android;

    if(remoteNotification != null && androidNotification != null && !kIsWeb){
     _localNotifications.show(
         remoteNotification.hashCode,
         remoteNotification.title,
         remoteNotification.body,
       NotificationDetails(
         android: AndroidNotificationDetails(
           "Test",
           "Testing",
           channelDescription: "Checking FCM from Firebase project",
           icon: "launch_background"
         )
       ));

    }



  }

}