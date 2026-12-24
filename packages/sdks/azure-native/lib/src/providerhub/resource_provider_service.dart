// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource provider service.
class const ResourceProviderService({
  /// The service name.
  final pulumi.Input<String?>? serviceName,

  /// The status.
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceName': ?serviceName, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
