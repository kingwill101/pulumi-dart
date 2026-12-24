// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The environment or the network to which cluster belongs
class const SCClusterNetworkEnvironmentEntityResponse({
  /// Environment of the referred resource
  final pulumi.Input<String?>? environment,

  /// ID of the referred resource
  final pulumi.Input<String?>? id,

  /// API URL for accessing or modifying the referred object
  final pulumi.Input<String?>? related,

  /// CRN reference to the referred resource
  final pulumi.Input<String?>? resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment': ?environment,
      'id': ?id,
      'related': ?related,
      'resourceName': ?resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      related: pulumi.decodeOptionalInput(map['related'], pulumi.decodeString),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
