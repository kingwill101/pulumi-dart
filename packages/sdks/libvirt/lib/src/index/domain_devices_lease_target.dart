// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesLeaseTarget({
  /// Sets the offset attribute for the lease target, indicating the starting point for the resource allocation.
  final pulumi.Input<double?>? offset,

  /// Defines the path attribute for the lease target, indicating the specific resource being leased.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'offset': ?offset, 'path': path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offset: pulumi.decodeOptionalInput(map['offset'], pulumi.decodeNumber),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
