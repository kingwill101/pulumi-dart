// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkcloud_get_storage_appliance_args_doc}
/// Arguments for getStorageAppliance.
/// {@endtemplate}
/// {@macro pulumi_networkcloud_get_storage_appliance_args_doc}
class const GetStorageApplianceArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the storage appliance.
  required final pulumi.Input<String> storageApplianceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'storageApplianceName': storageApplianceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageApplianceName: pulumi.decodeInput(
        map['storageApplianceName'],
        pulumi.decodeString,
      ),
    );
  }
}
