// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Body logging settings.
class const BodyDiagnosticSettingsResponse({
  /// Number of request body bytes to log.
  final pulumi.Input<int?>? bytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bytes': ?bytes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bytes: pulumi.decodeOptionalInput(map['bytes'], pulumi.decodeInt),
    );
  }
}
