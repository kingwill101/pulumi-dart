// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkloadCrrAccessTokenResponse({
  /// Access token used for authentication
  final pulumi.Input<String?>? accessTokenString,

  /// Active region name of BMS Stamp
  final pulumi.Input<String?>? bMSActiveRegion,

  /// Backup Management Type
  final pulumi.Input<String?>? backupManagementType,

  /// Container Id
  final pulumi.Input<String?>? containerId,

  /// Container Unique name
  final pulumi.Input<String?>? containerName,

  /// Container Type
  final pulumi.Input<String?>? containerType,

  /// CoordinatorServiceStampId to be used by BCM in restore call
  final pulumi.Input<String?>? coordinatorServiceStampId,

  /// CoordinatorServiceStampUri to be used by BCM in restore call
  final pulumi.Input<String?>? coordinatorServiceStampUri,

  /// Datasource Container Unique Name
  final pulumi.Input<String?>? datasourceContainerName,

  /// Datasource Id
  final pulumi.Input<String?>? datasourceId,

  /// Datasource Friendly Name
  final pulumi.Input<String?>? datasourceName,

  /// Datasource Type
  final pulumi.Input<String?>? datasourceType,

  /// Type of the specific object - used for deserializing
  /// Expected value is 'WorkloadCrrAccessToken'.
  required final pulumi.Input<String> objectType,

  /// Policy Id
  final pulumi.Input<String?>? policyId,

  /// Policy Name
  final pulumi.Input<String?>? policyName,
  final pulumi.Input<String?>? protectableObjectContainerHostOsName,
  final pulumi.Input<String?>? protectableObjectFriendlyName,
  final pulumi.Input<String?>? protectableObjectParentLogicalContainerName,
  final pulumi.Input<String?>? protectableObjectProtectionState,
  final pulumi.Input<String?>? protectableObjectUniqueName,
  final pulumi.Input<String?>? protectableObjectWorkloadType,

  /// Protected item container id
  final pulumi.Input<double?>? protectionContainerId,

  /// ProtectionServiceStampId to be used by BCM in restore call
  final pulumi.Input<String?>? protectionServiceStampId,

  /// ProtectionServiceStampUri to be used by BCM in restore call
  final pulumi.Input<String?>? protectionServiceStampUri,

  /// Recovery Point Id
  final pulumi.Input<String?>? recoveryPointId,

  /// Recovery Point Time
  final pulumi.Input<String?>? recoveryPointTime,

  /// Resource Group name of the source vault
  final pulumi.Input<String?>? resourceGroupName,

  /// Resource Id of the source vault
  final pulumi.Input<String?>? resourceId,

  /// Resource Name of the source vault
  final pulumi.Input<String?>? resourceName,

  /// Recovery point information: Managed virtual machine
  final pulumi.Input<bool?>? rpIsManagedVirtualMachine,

  /// Recovery point information: Original SA option
  final pulumi.Input<bool?>? rpOriginalSAOption,

  /// Recovery point Tier Information
  final pulumi.Input<Map<String, String>?>? rpTierInformation,

  /// Recovery point information: VM size description
  final pulumi.Input<String?>? rpVMSizeDescription,

  /// Subscription Id of the source vault
  final pulumi.Input<String?>? subscriptionId,

  /// Extended Information about the token like FileSpec etc.
  final pulumi.Input<String?>? tokenExtendedInformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTokenString': ?accessTokenString,
      'bMSActiveRegion': ?bMSActiveRegion,
      'backupManagementType': ?backupManagementType,
      'containerId': ?containerId,
      'containerName': ?containerName,
      'containerType': ?containerType,
      'coordinatorServiceStampId': ?coordinatorServiceStampId,
      'coordinatorServiceStampUri': ?coordinatorServiceStampUri,
      'datasourceContainerName': ?datasourceContainerName,
      'datasourceId': ?datasourceId,
      'datasourceName': ?datasourceName,
      'datasourceType': ?datasourceType,
      'objectType': objectType,
      'policyId': ?policyId,
      'policyName': ?policyName,
      'protectableObjectContainerHostOsName':
          ?protectableObjectContainerHostOsName,
      'protectableObjectFriendlyName': ?protectableObjectFriendlyName,
      'protectableObjectParentLogicalContainerName':
          ?protectableObjectParentLogicalContainerName,
      'protectableObjectProtectionState': ?protectableObjectProtectionState,
      'protectableObjectUniqueName': ?protectableObjectUniqueName,
      'protectableObjectWorkloadType': ?protectableObjectWorkloadType,
      'protectionContainerId': ?protectionContainerId,
      'protectionServiceStampId': ?protectionServiceStampId,
      'protectionServiceStampUri': ?protectionServiceStampUri,
      'recoveryPointId': ?recoveryPointId,
      'recoveryPointTime': ?recoveryPointTime,
      'resourceGroupName': ?resourceGroupName,
      'resourceId': ?resourceId,
      'resourceName': ?resourceName,
      'rpIsManagedVirtualMachine': ?rpIsManagedVirtualMachine,
      'rpOriginalSAOption': ?rpOriginalSAOption,
      'rpTierInformation': ?rpTierInformation,
      'rpVMSizeDescription': ?rpVMSizeDescription,
      'subscriptionId': ?subscriptionId,
      'tokenExtendedInformation': ?tokenExtendedInformation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTokenString: pulumi.decodeOptionalInput(
        map['accessTokenString'],
        pulumi.decodeString,
      ),
      bMSActiveRegion: pulumi.decodeOptionalInput(
        map['bMSActiveRegion'],
        pulumi.decodeString,
      ),
      backupManagementType: pulumi.decodeOptionalInput(
        map['backupManagementType'],
        pulumi.decodeString,
      ),
      containerId: pulumi.decodeOptionalInput(
        map['containerId'],
        pulumi.decodeString,
      ),
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      containerType: pulumi.decodeOptionalInput(
        map['containerType'],
        pulumi.decodeString,
      ),
      coordinatorServiceStampId: pulumi.decodeOptionalInput(
        map['coordinatorServiceStampId'],
        pulumi.decodeString,
      ),
      coordinatorServiceStampUri: pulumi.decodeOptionalInput(
        map['coordinatorServiceStampUri'],
        pulumi.decodeString,
      ),
      datasourceContainerName: pulumi.decodeOptionalInput(
        map['datasourceContainerName'],
        pulumi.decodeString,
      ),
      datasourceId: pulumi.decodeOptionalInput(
        map['datasourceId'],
        pulumi.decodeString,
      ),
      datasourceName: pulumi.decodeOptionalInput(
        map['datasourceName'],
        pulumi.decodeString,
      ),
      datasourceType: pulumi.decodeOptionalInput(
        map['datasourceType'],
        pulumi.decodeString,
      ),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      protectableObjectContainerHostOsName: pulumi.decodeOptionalInput(
        map['protectableObjectContainerHostOsName'],
        pulumi.decodeString,
      ),
      protectableObjectFriendlyName: pulumi.decodeOptionalInput(
        map['protectableObjectFriendlyName'],
        pulumi.decodeString,
      ),
      protectableObjectParentLogicalContainerName: pulumi.decodeOptionalInput(
        map['protectableObjectParentLogicalContainerName'],
        pulumi.decodeString,
      ),
      protectableObjectProtectionState: pulumi.decodeOptionalInput(
        map['protectableObjectProtectionState'],
        pulumi.decodeString,
      ),
      protectableObjectUniqueName: pulumi.decodeOptionalInput(
        map['protectableObjectUniqueName'],
        pulumi.decodeString,
      ),
      protectableObjectWorkloadType: pulumi.decodeOptionalInput(
        map['protectableObjectWorkloadType'],
        pulumi.decodeString,
      ),
      protectionContainerId: pulumi.decodeOptionalInput(
        map['protectionContainerId'],
        pulumi.decodeNumber,
      ),
      protectionServiceStampId: pulumi.decodeOptionalInput(
        map['protectionServiceStampId'],
        pulumi.decodeString,
      ),
      protectionServiceStampUri: pulumi.decodeOptionalInput(
        map['protectionServiceStampUri'],
        pulumi.decodeString,
      ),
      recoveryPointId: pulumi.decodeOptionalInput(
        map['recoveryPointId'],
        pulumi.decodeString,
      ),
      recoveryPointTime: pulumi.decodeOptionalInput(
        map['recoveryPointTime'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      rpIsManagedVirtualMachine: pulumi.decodeOptionalInput(
        map['rpIsManagedVirtualMachine'],
        pulumi.decodeBool,
      ),
      rpOriginalSAOption: pulumi.decodeOptionalInput(
        map['rpOriginalSAOption'],
        pulumi.decodeBool,
      ),
      rpTierInformation: pulumi.decodeOptionalInput(
        map['rpTierInformation'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      rpVMSizeDescription: pulumi.decodeOptionalInput(
        map['rpVMSizeDescription'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tokenExtendedInformation: pulumi.decodeOptionalInput(
        map['tokenExtendedInformation'],
        pulumi.decodeString,
      ),
    );
  }
}
