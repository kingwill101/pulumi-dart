// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Traffic weight assigned to a revision
class TrafficWeightResponse {
  /// Associates a traffic label with a revision
  final pulumi.Input<String?>? label;

  /// Indicates that the traffic weight belongs to a latest stable revision
  final pulumi.Input<bool?>? latestRevision;

  /// Name of a revision
  final pulumi.Input<String?>? revisionName;

  /// Traffic weight assigned to a revision
  final pulumi.Input<int?>? weight;

  /// Creates a new [TrafficWeightResponse].
  /// [label] Associates a traffic label with a revision
  /// [latestRevision] Indicates that the traffic weight belongs to a latest stable revision
  /// [revisionName] Name of a revision
  /// [weight] Traffic weight assigned to a revision
  new({
    this.label,
    pulumi.Input<bool?>? latestRevision,
    this.revisionName,
    this.weight,
  }) : latestRevision = latestRevision ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'label': ?label,
      'latestRevision': ?latestRevision,
      'revisionName': ?revisionName,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      latestRevision: pulumi.decodeOptionalInput(
        map['latestRevision'],
        pulumi.decodeBool,
      ),
      revisionName: pulumi.decodeOptionalInput(
        map['revisionName'],
        pulumi.decodeString,
      ),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
