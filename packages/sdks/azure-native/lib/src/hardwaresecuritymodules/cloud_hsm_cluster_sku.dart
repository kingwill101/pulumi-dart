// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_hsm_cluster_sku_name.dart';

/// Cloud Hsm Cluster SKU information
class const CloudHsmClusterSku({
  /// Sku capacity
  final pulumi.Input<int?>? capacity,

  /// Sku family of the Cloud HSM Cluster
  required final pulumi.Input<dynamic> family,

  /// Sku name of the Cloud HSM Cluster
  required final pulumi.Input<CloudHsmClusterSkuName> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'family': family,
      'name': pulumi.Input.mapInputValue<CloudHsmClusterSkuName, String>(
        name,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      family: pulumi.decodeInput(map['family'], (value) => value),
      name: pulumi.decodeEnumInput(
        map['name'],
        CloudHsmClusterSkuName.fromValue,
      ),
    );
  }
}
