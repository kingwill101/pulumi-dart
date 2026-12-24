// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cloud Logging configurations for publicly visible zones.
class const ManagedZoneCloudLoggingConfigDnsV1beta2({
  /// If set, enable query logging for this ManagedZone. False by default, making logging opt-in.
  final pulumi.Input<bool?>? enableLogging,
  final pulumi.Input<String?>? kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableLogging': ?enableLogging, 'kind': ?kind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableLogging: pulumi.decodeOptionalInput(
        map['enableLogging'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
    );
  }
}
