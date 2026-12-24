// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HubBrowserCredential({
  /// The subject name of web push.
  required final pulumi.Input<String> subject,

  /// The Voluntary Application Server Identification (VAPID) private key.
  required final pulumi.Input<String> vapidPrivateKey,

  /// The Voluntary Application Server Identification (VAPID) public key.
  required final pulumi.Input<String> vapidPublicKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subject': subject,
      'vapidPrivateKey': vapidPrivateKey,
      'vapidPublicKey': vapidPublicKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      vapidPrivateKey: pulumi.decodeInput(
        map['vapidPrivateKey'],
        pulumi.decodeString,
      ),
      vapidPublicKey: pulumi.decodeInput(
        map['vapidPublicKey'],
        pulumi.decodeString,
      ),
    );
  }
}
