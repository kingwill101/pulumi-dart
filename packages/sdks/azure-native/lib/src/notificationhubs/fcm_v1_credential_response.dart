// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of a NotificationHub FcmV1Credential.
class const FcmV1CredentialResponse({
  /// Gets or sets client email.
  required final pulumi.Input<String> clientEmail,

  /// Gets or sets private key.
  required final pulumi.Input<String> privateKey,

  /// Gets or sets project id.
  required final pulumi.Input<String> projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientEmail': clientEmail,
      'privateKey': privateKey,
      'projectId': projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientEmail: pulumi.decodeInput(map['clientEmail'], pulumi.decodeString),
      privateKey: pulumi.decodeInput(map['privateKey'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
    );
  }
}
