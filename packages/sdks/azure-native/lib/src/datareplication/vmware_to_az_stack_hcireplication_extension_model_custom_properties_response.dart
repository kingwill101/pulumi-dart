// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VMware to AzStackHCI Replication extension model custom properties.
class const VMwareToAzStackHCIReplicationExtensionModelCustomPropertiesResponse({
  /// Gets or sets the Uri of ASR.
  required final pulumi.Input<String> asrServiceUri,

  /// Gets or sets the ARM Id of the target AzStackHCI fabric.
  required final pulumi.Input<String> azStackHciFabricArmId,

  /// Gets or sets the ARM Id of the AzStackHCI site.
  required final pulumi.Input<String> azStackHciSiteId,

  /// Gets or sets the Uri of Gateway.
  required final pulumi.Input<String> gatewayServiceUri,

  /// Gets or sets the instance type.
  /// Expected value is 'VMwareToAzStackHCI'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the Uri of Rcm.
  required final pulumi.Input<String> rcmServiceUri,

  /// Gets or sets the resource group.
  required final pulumi.Input<String> resourceGroup,

  /// Gets or sets the resource location.
  required final pulumi.Input<String> resourceLocation,

  /// Gets or sets the gateway service Id of source.
  required final pulumi.Input<String> sourceGatewayServiceId,

  /// Gets or sets the source storage container name.
  required final pulumi.Input<String> sourceStorageContainerName,

  /// Gets or sets the storage account Id.
  final pulumi.Input<String?>? storageAccountId,

  /// Gets or sets the Sas Secret of storage account.
  final pulumi.Input<String?>? storageAccountSasSecretName,

  /// Gets or sets the subscription.
  required final pulumi.Input<String> subscriptionId,

  /// Gets or sets the gateway service Id of target.
  required final pulumi.Input<String> targetGatewayServiceId,

  /// Gets or sets the target storage container name.
  required final pulumi.Input<String> targetStorageContainerName,

  /// Gets or sets the ARM Id of the source VMware fabric.
  required final pulumi.Input<String> vmwareFabricArmId,

  /// Gets or sets the ARM Id of the VMware site.
  required final pulumi.Input<String> vmwareSiteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asrServiceUri': asrServiceUri,
      'azStackHciFabricArmId': azStackHciFabricArmId,
      'azStackHciSiteId': azStackHciSiteId,
      'gatewayServiceUri': gatewayServiceUri,
      'instanceType': instanceType,
      'rcmServiceUri': rcmServiceUri,
      'resourceGroup': resourceGroup,
      'resourceLocation': resourceLocation,
      'sourceGatewayServiceId': sourceGatewayServiceId,
      'sourceStorageContainerName': sourceStorageContainerName,
      'storageAccountId': ?storageAccountId,
      'storageAccountSasSecretName': ?storageAccountSasSecretName,
      'subscriptionId': subscriptionId,
      'targetGatewayServiceId': targetGatewayServiceId,
      'targetStorageContainerName': targetStorageContainerName,
      'vmwareFabricArmId': vmwareFabricArmId,
      'vmwareSiteId': vmwareSiteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asrServiceUri: pulumi.decodeInput(
        map['asrServiceUri'],
        pulumi.decodeString,
      ),
      azStackHciFabricArmId: pulumi.decodeInput(
        map['azStackHciFabricArmId'],
        pulumi.decodeString,
      ),
      azStackHciSiteId: pulumi.decodeInput(
        map['azStackHciSiteId'],
        pulumi.decodeString,
      ),
      gatewayServiceUri: pulumi.decodeInput(
        map['gatewayServiceUri'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      rcmServiceUri: pulumi.decodeInput(
        map['rcmServiceUri'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      resourceLocation: pulumi.decodeInput(
        map['resourceLocation'],
        pulumi.decodeString,
      ),
      sourceGatewayServiceId: pulumi.decodeInput(
        map['sourceGatewayServiceId'],
        pulumi.decodeString,
      ),
      sourceStorageContainerName: pulumi.decodeInput(
        map['sourceStorageContainerName'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountSasSecretName: pulumi.decodeOptionalInput(
        map['storageAccountSasSecretName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      targetGatewayServiceId: pulumi.decodeInput(
        map['targetGatewayServiceId'],
        pulumi.decodeString,
      ),
      targetStorageContainerName: pulumi.decodeInput(
        map['targetStorageContainerName'],
        pulumi.decodeString,
      ),
      vmwareFabricArmId: pulumi.decodeInput(
        map['vmwareFabricArmId'],
        pulumi.decodeString,
      ),
      vmwareSiteId: pulumi.decodeInput(
        map['vmwareSiteId'],
        pulumi.decodeString,
      ),
    );
  }
}
