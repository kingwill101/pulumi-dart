// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration options for private workstation clusters.
class const PrivateClusterConfigWorkstationsV1beta({
  /// Optional. Additional projects that are allowed to attach to the workstation cluster's service attachment. By default, the workstation cluster's project and the VPC host project (if different) are allowed.
  final pulumi.Input<List<String>?>? allowedProjects,

  /// Immutable. Whether Workstations endpoint is private.
  final pulumi.Input<bool?>? enablePrivateEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedProjects': ?allowedProjects,
      'enablePrivateEndpoint': ?enablePrivateEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedProjects: pulumi.decodeOptionalInput(
        map['allowedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enablePrivateEndpoint: pulumi.decodeOptionalInput(
        map['enablePrivateEndpoint'],
        pulumi.decodeBool,
      ),
    );
  }
}
