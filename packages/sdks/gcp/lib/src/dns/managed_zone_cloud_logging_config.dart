// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedZoneCloudLoggingConfig({
  /// If set, enable query logging for this ManagedZone. False by default, making logging opt-in.
  required final pulumi.Input<bool> enableLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableLogging': enableLogging};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableLogging: pulumi.decodeInput(
        map['enableLogging'],
        pulumi.decodeBool,
      ),
    );
  }
}
