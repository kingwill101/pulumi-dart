// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Auto-scaling properties of a Big Data pool powered by Apache Spark
class const AutoScalePropertiesResponse({
  /// Whether automatic scaling is enabled for the Big Data pool.
  final pulumi.Input<bool?>? enabled,

  /// The maximum number of nodes the Big Data pool can support.
  final pulumi.Input<int?>? maxNodeCount,

  /// The minimum number of nodes the Big Data pool can support.
  final pulumi.Input<int?>? minNodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'maxNodeCount': ?maxNodeCount,
      'minNodeCount': ?minNodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      maxNodeCount: pulumi.decodeOptionalInput(
        map['maxNodeCount'],
        pulumi.decodeInt,
      ),
      minNodeCount: pulumi.decodeOptionalInput(
        map['minNodeCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
