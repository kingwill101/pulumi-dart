// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the status and behavior of a service.
class const ServiceStatusResponse({
  /// The behavior of the service when the Arc-enabled machine starts up.
  final pulumi.Input<String?>? startupType,

  /// The current status of the service.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'startupType': ?startupType, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startupType: pulumi.decodeOptionalInput(
        map['startupType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
