import 'package:samples_flutter/models/base/model.dart';

class AboutPageModel extends Model {
  final String title = "A.B.O.U.T";

  final String message1 =
  """Sample app using MVVM arhitecture on Flutter.
  \nWorks both on the mobile and the web.""";

  final String message2 =
  """Used Provider package for the state management obtainance.
  \nOn-board decent and strong pattern arrangement, configuration and ierarchy.""";

  final String message3 = "See U soon. Git: https://github.com/maxoiduss";

  final sendButtonText = "Check how it sends stats";
}