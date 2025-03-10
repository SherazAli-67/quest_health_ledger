import 'package:fluttertoast/fluttertoast.dart';

class Utils {
  static void showToastMessage({required String msg}){
    Fluttertoast.showToast(msg: msg, gravity: ToastGravity.SNACKBAR);
  }
}