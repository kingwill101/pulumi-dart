// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Read-only endpoint of the failover group instance.
class const InstanceFailoverGroupReadOnlyEndpoint({
  /// Failover policy of the read-only endpoint for the failover group.
  final pulumi.Input<dynamic>? failoverPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'failoverPolicy': ?failoverPolicy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverPolicy: pulumi.decodeOptionalInput(
        map['failoverPolicy'],
        (value) => value,
      ),
    );
  }
}
