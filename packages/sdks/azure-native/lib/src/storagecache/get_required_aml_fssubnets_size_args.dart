// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_name.dart';

/// {@template pulumi_storagecache_get_required_aml_fssubnets_size_args_doc}
/// Arguments for getRequiredAmlFSSubnetsSize.
/// {@endtemplate}
/// {@macro pulumi_storagecache_get_required_aml_fssubnets_size_args_doc}
class const GetRequiredAmlFSSubnetsSizeArgs({
  /// SKU for the resource.
  final pulumi.Input<SkuName?>? sku,

  /// The size of the AML file system, in TiB.
  final pulumi.Input<double?>? storageCapacityTiB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sku': ?pulumi.Input.mapOptionalInputValue<SkuName, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'storageCapacityTiB': ?storageCapacityTiB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sku: pulumi.decodeOptionalObjectInput(map['sku'], SkuName.fromMap),
      storageCapacityTiB: pulumi.decodeOptionalInput(
        map['storageCapacityTiB'],
        pulumi.decodeNumber,
      ),
    );
  }
}
