// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource provider service.
class const ResourceProviderServiceResponse({
  /// The service name.
  final pulumi.Input<String?>? serviceName,

  /// The status.
  final pulumi.Input<String?>? status,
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
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
