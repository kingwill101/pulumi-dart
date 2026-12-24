// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cloud Logging configurations for publicly visible zones.
class const ManagedZoneCloudLoggingConfigResponseDnsV1beta2({
  /// If set, enable query logging for this ManagedZone. False by default, making logging opt-in.
  required final pulumi.Input<bool> enableLogging,
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableLogging': enableLogging, 'kind': kind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableLogging: pulumi.decodeInput(
        map['enableLogging'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}
