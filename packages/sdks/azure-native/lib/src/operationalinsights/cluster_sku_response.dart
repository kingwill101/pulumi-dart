// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The cluster sku definition.
class const ClusterSkuResponse({
  /// The capacity reservation level in Gigabytes for this cluster.
  final pulumi.Input<double?>? capacity,

  /// The SKU (tier) of a cluster.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacity': ?capacity, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(
        map['capacity'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
