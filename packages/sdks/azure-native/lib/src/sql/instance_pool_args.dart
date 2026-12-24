// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku.dart';

/// {@template pulumi_sql_instance_pool_args_doc}
/// The set of arguments for InstancePool.
/// {@endtemplate}
/// {@macro pulumi_sql_instance_pool_args_doc}
class const InstancePoolArgs({
  /// The name of the instance pool to be created or updated.
  final pulumi.Input<String?>? instancePoolName,

  /// The license type. Possible values are 'LicenseIncluded' (price for SQL license is included) and 'BasePrice' (without SQL license price).
  required final pulumi.Input<dynamic> licenseType,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Specifies maintenance configuration id to apply to this managed instance.
  final pulumi.Input<String?>? maintenanceConfigurationId,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name and tier of the SKU.
  final pulumi.Input<Sku?>? sku,

  /// Resource ID of the subnet to place this instance pool in.
  required final pulumi.Input<String> subnetId,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Count of vCores belonging to this instance pool.
  required final pulumi.Input<int> vCores,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instancePoolName': ?instancePoolName,
      'licenseType': licenseType,
      'location': ?location,
      'maintenanceConfigurationId': ?maintenanceConfigurationId,
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'subnetId': subnetId,
      'tags': ?tags,
      'vCores': vCores,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instancePoolName: pulumi.decodeOptionalInput(
        map['instancePoolName'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeInput(map['licenseType'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceConfigurationId: pulumi.decodeOptionalInput(
        map['maintenanceConfigurationId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vCores: pulumi.decodeInput(map['vCores'], pulumi.decodeInt),
    );
  }
}
