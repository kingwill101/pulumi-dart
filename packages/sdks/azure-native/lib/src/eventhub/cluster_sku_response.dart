// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU parameters particular to a cluster instance.
class const ClusterSkuResponse({
  /// The quantity of Event Hubs Cluster Capacity Units contained in this cluster.
  final pulumi.Input<int?>? capacity,

  /// Name of this SKU.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacity': ?capacity, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
