import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';

Future<void> sendOtpEmail(String body, String subject, String recipientEmail) async {
  String username = 'hazari.attendance.app@gmail.com';
  String appPassword = 'wfdm ttzm tpbp bjyi';

  final smtpServer = gmail(username, appPassword);

  final message = Message()
    ..from = Address(username, 'Hazari')
    ..recipients.add(recipientEmail)
    ..subject = subject
    ..text = body;

  try {
    final sendReport = await send(message, smtpServer);
    return Future.value(sendReport);
  } on MailerException catch (e) {
    return Future.error(e);
  }
}
