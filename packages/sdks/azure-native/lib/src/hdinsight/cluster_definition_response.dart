// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The cluster definition.
class const ClusterDefinitionResponse({
  /// The link to the blueprint.
  final pulumi.Input<String?>? blueprint,

  /// The versions of different services in the cluster.
  final pulumi.Input<Map<String, String>?>? componentVersion,

  /// The cluster configurations.
  final pulumi.Input<dynamic>? configurations,

  /// The type of cluster.
  final pulumi.Input<String?>? kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueprint': ?blueprint,
      'componentVersion': ?componentVersion,
      'configurations': ?configurations,
      'kind': ?kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blueprint: pulumi.decodeOptionalInput(
        map['blueprint'],
        pulumi.decodeString,
      ),
      componentVersion: pulumi.decodeOptionalInput(
        map['componentVersion'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      configurations: pulumi.decodeOptionalInput(
        map['configurations'],
        (value) => value,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
    );
  }
}
