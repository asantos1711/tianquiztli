import 'package:firebase_database/firebase_database.dart';

class MyFirebase{
  static DatabaseReference refRT() {
    return FirebaseDatabase.instance.ref();
  }

  // DatabaseReference refRT = FirebaseDatabase.instance.ref();
}