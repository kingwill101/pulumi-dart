// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of VersioningConfiguration
class VersioningConfigurationResponse {
  /// The versioning state of the bucket.
  final pulumi.Input<String?>? status;

  /// Creates a new [VersioningConfigurationResponse].
  /// [status] The versioning state of the bucket.
  new({pulumi.Input<String?>? status})
    : status = status ?? pulumi.Input.fromValue('Suspended');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
