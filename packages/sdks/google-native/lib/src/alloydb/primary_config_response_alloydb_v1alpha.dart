// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for the primary cluster. It has the list of clusters that are replicating from this cluster. This should be set if and only if the cluster is of type PRIMARY.
class const PrimaryConfigResponseAlloydbV1alpha({
  /// Names of the clusters that are replicating from this cluster.
  required final pulumi.Input<List<String>> secondaryClusterNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secondaryClusterNames': secondaryClusterNames};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secondaryClusterNames: pulumi.decodeInput(
        map['secondaryClusterNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
