// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The TLS certificate properties of the connected registry login server.
class const TlsCertificatePropertiesResponse({
  /// Indicates the location of the certificates.
  required final pulumi.Input<String> location,

  /// The type of certificate location.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': location, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
