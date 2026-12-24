// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of VersioningConfiguration
class VersioningConfiguration {
  /// The versioning state of the bucket.
  final pulumi.Input<dynamic>? status;

  /// Creates a new [VersioningConfiguration].
  /// [status] The versioning state of the bucket.
  new({pulumi.Input<dynamic>? status})
    : status = status ?? pulumi.Input.fromValue('Suspended');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
