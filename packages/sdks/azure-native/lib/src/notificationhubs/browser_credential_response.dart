// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of a NotificationHub BrowserCredential.
class const BrowserCredentialResponse({
  /// Gets or sets web push subject.
  required final pulumi.Input<String> subject,

  /// Gets or sets VAPID private key.
  required final pulumi.Input<String> vapidPrivateKey,

  /// Gets or sets VAPID public key.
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
