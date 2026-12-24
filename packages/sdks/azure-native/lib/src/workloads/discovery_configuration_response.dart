// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Discovery Details.
class const DiscoveryConfigurationResponse({
  /// The geo-location where the SAP system exists.
  required final pulumi.Input<String> appLocation,

  /// The virtual machine ID of the Central Server.
  final pulumi.Input<String?>? centralServerVmId,

  /// The configuration Type.
  /// Expected value is 'Discovery'.
  required final pulumi.Input<String> configurationType,

  /// The custom storage account name for the storage account created by the service in the managed resource group created as part of VIS deployment.&lt;br&gt;&lt;br&gt;Refer to the storage account naming rules [here](https://learn.microsoft.com/azure/azure-resource-manager/management/resource-name-rules#microsoftstorage).&lt;br&gt;&lt;br&gt;If not provided, the service will create the storage account with a random name.
  final pulumi.Input<String?>? managedRgStorageAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLocation': appLocation,
      'centralServerVmId': ?centralServerVmId,
      'configurationType': configurationType,
      'managedRgStorageAccountName': ?managedRgStorageAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLocation: pulumi.decodeInput(map['appLocation'], pulumi.decodeString),
      centralServerVmId: pulumi.decodeOptionalInput(
        map['centralServerVmId'],
        pulumi.decodeString,
      ),
      configurationType: pulumi.decodeInput(
        map['configurationType'],
        pulumi.decodeString,
      ),
      managedRgStorageAccountName: pulumi.decodeOptionalInput(
        map['managedRgStorageAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
