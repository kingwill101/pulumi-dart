// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The compute properties of the cluster. This includes the virtual-cores/memory and scaling options applied to servers in the cluster.
class const ComputePropertiesResponse({
  /// The compute tier to assign to the cluster, where each tier maps to a virtual-core and memory size. Example values: 'M30', 'M40'.
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tier': ?tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
