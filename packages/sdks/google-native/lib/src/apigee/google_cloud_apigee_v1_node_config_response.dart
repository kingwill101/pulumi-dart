// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NodeConfig for setting the min/max number of nodes associated with the environment.
class const GoogleCloudApigeeV1NodeConfigResponse({
  /// The current total number of gateway nodes that each environment currently has across all instances.
  required final pulumi.Input<String> currentAggregateNodeCount,

  /// Optional. The maximum total number of gateway nodes that the is reserved for all instances that has the specified environment. If not specified, the default is determined by the recommended maximum number of nodes for that gateway.
  required final pulumi.Input<String> maxNodeCount,

  /// Optional. The minimum total number of gateway nodes that the is reserved for all instances that has the specified environment. If not specified, the default is determined by the recommended minimum number of nodes for that gateway.
  required final pulumi.Input<String> minNodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentAggregateNodeCount': currentAggregateNodeCount,
      'maxNodeCount': maxNodeCount,
      'minNodeCount': minNodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentAggregateNodeCount: pulumi.decodeInput(
        map['currentAggregateNodeCount'],
        pulumi.decodeString,
      ),
      maxNodeCount: pulumi.decodeInput(
        map['maxNodeCount'],
        pulumi.decodeString,
      ),
      minNodeCount: pulumi.decodeInput(
        map['minNodeCount'],
        pulumi.decodeString,
      ),
    );
  }
}
