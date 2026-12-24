// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOauthClientsResultClientUriVerification({
  /// Current verification status for the client URI host.
  /// Available values: "pending", "inProgress", "verified", "failed".
  required final pulumi.Input<String> status,

  /// Exact TXT record value that must be added to DNS to prove ownership of the client URI host.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': status, 'text': text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
