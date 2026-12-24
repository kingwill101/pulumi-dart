// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the resource properties.
class const GuestAgentProfile({
  /// Gets or sets the Public Key provided by the client for enabling guest management.
  final pulumi.Input<String?>? clientPublicKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clientPublicKey': ?clientPublicKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientPublicKey: pulumi.decodeOptionalInput(
        map['clientPublicKey'],
        pulumi.decodeString,
      ),
    );
  }
}
