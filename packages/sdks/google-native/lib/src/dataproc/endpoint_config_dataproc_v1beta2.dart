// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Endpoint config for this cluster
class const EndpointConfigDataprocV1beta2({
  /// Optional. If true, enable http access to specific ports on the cluster from external sources. Defaults to false.
  final pulumi.Input<bool?>? enableHttpPortAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableHttpPortAccess': ?enableHttpPortAccess};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableHttpPortAccess: pulumi.decodeOptionalInput(
        map['enableHttpPortAccess'],
        pulumi.decodeBool,
      ),
    );
  }
}
