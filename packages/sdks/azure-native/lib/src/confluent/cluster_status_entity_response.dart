// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the cluster record
class const ClusterStatusEntityResponse({
  /// The number of Confluent Kafka Units
  final pulumi.Input<int?>? cku,

  /// The lifecycle phase of the cluster
  final pulumi.Input<String?>? phase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cku': ?cku, 'phase': ?phase};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cku: pulumi.decodeOptionalInput(map['cku'], pulumi.decodeInt),
      phase: pulumi.decodeOptionalInput(map['phase'], pulumi.decodeString),
    );
  }
}
