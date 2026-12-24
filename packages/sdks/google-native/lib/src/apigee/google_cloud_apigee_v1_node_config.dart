// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NodeConfig for setting the min/max number of nodes associated with the environment.
class const GoogleCloudApigeeV1NodeConfig({
  /// Optional. The maximum total number of gateway nodes that the is reserved for all instances that has the specified environment. If not specified, the default is determined by the recommended maximum number of nodes for that gateway.
  final pulumi.Input<String?>? maxNodeCount,

  /// Optional. The minimum total number of gateway nodes that the is reserved for all instances that has the specified environment. If not specified, the default is determined by the recommended minimum number of nodes for that gateway.
  final pulumi.Input<String?>? minNodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNodeCount': ?maxNodeCount,
      'minNodeCount': ?minNodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNodeCount: pulumi.decodeOptionalInput(
        map['maxNodeCount'],
        pulumi.decodeString,
      ),
      minNodeCount: pulumi.decodeOptionalInput(
        map['minNodeCount'],
        pulumi.decodeString,
      ),
    );
  }
}
