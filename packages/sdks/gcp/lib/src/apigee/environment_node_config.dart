// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentNodeConfig({
  /// (Output)
  /// The current total number of gateway nodes that each environment currently has across
  /// all instances.
  final pulumi.Input<String?>? currentAggregateNodeCount,

  /// The maximum total number of gateway nodes that the is reserved for all instances that
  /// has the specified environment. If not specified, the default is determined by the
  /// recommended maximum number of nodes for that gateway.
  final pulumi.Input<String?>? maxNodeCount,

  /// The minimum total number of gateway nodes that the is reserved for all instances that
  /// has the specified environment. If not specified, the default is determined by the
  /// recommended minimum number of nodes for that gateway.
  final pulumi.Input<String?>? minNodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentAggregateNodeCount': ?currentAggregateNodeCount,
      'maxNodeCount': ?maxNodeCount,
      'minNodeCount': ?minNodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentAggregateNodeCount: pulumi.decodeOptionalInput(
        map['currentAggregateNodeCount'],
        pulumi.decodeString,
      ),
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
