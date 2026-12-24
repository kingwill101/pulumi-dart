// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'image_repository_credentials_response.dart';
import 'network_attachment_response.dart';
import 'ssh_public_key_response.dart';
import 'storage_profile_response.dart';
import 'system_data_response.dart';
import 'virtual_machine_placement_hint_response.dart';

/// Result data returned by getVirtualMachine.
class GetVirtualMachineResult {
  /// The name of the administrator to which the ssh public keys will be added into the authorized keys.
  final String? adminUsername;

  /// The cluster availability zone containing this virtual machine.
  final String? availabilityZone;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The resource ID of the bare metal machine that hosts the virtual machine.
  final String? bareMetalMachineId;

  /// Selects the boot method for the virtual machine.
  final String? bootMethod;

  /// The cloud service network that provides platform-level services for the virtual machine.
  final NetworkAttachmentResponse? cloudServicesNetworkAttachment;

  /// The resource ID of the cluster the virtual machine is created for.
  final String? clusterId;

  /// The extended location to use for creation of a VM console resource.
  final ExtendedLocationResponse? consoleExtendedLocation;

  /// The number of CPU cores in the virtual machine.
  final double? cpuCores;

  /// The more detailed status of the virtual machine.
  final String? detailedStatus;

  /// The descriptive message about the current detailed status.
  final String? detailedStatusMessage;

  /// Resource ETag.
  final String? etag;

  /// The extended location of the cluster associated with the resource.
  final ExtendedLocationResponse? extendedLocation;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// Field Deprecated, the value will be ignored if provided. The indicator of whether one of the specified CPU cores is isolated to run the emulator thread for this virtual machine.
  final String? isolateEmulatorThread;

  /// The geo-location where the resource lives
  final String? location;

  /// The memory size of the virtual machine. Allocations are measured in gibibytes.
  final double? memorySizeGB;

  /// The name of the resource
  final String? name;

  /// The list of network attachments to the virtual machine.
  final List<NetworkAttachmentResponse>? networkAttachments;

  /// The Base64 encoded cloud-init network data.
  final String? networkData;

  /// The scheduling hints for the virtual machine.
  final List<VirtualMachinePlacementHintResponse>? placementHints;

  /// The power state of the virtual machine.
  final String? powerState;

  /// The provisioning state of the virtual machine.
  final String? provisioningState;

  /// The list of ssh public keys. Each key will be added to the virtual machine using the cloud-init ssh_authorized_keys mechanism for the adminUsername.
  final List<SshPublicKeyResponse>? sshPublicKeys;

  /// The storage profile that specifies size and other parameters about the disks related to the virtual machine.
  final StorageProfileResponse? storageProfile;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// The Base64 encoded cloud-init user data.
  final String? userData;

  /// Field Deprecated, use virtualizationModel instead. The type of the virtio interface.
  final String? virtioInterface;

  /// The type of the device model to use.
  final String? vmDeviceModel;

  /// The virtual machine image that is currently provisioned to the OS disk, using the full url and tag notation used to pull the image.
  final String? vmImage;

  /// The credentials used to login to the image repository that has access to the specified image.
  final ImageRepositoryCredentialsResponse? vmImageRepositoryCredentials;

  /// The resource IDs of volumes that are attached to the virtual machine.
  final List<String>? volumes;

  /// Creates a new [GetVirtualMachineResult].
  /// [adminUsername] The name of the administrator to which the ssh public keys will be added into the authorized keys.
  /// [availabilityZone] The cluster availability zone containing this virtual machine.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [bareMetalMachineId] The resource ID of the bare metal machine that hosts the virtual machine.
  /// [bootMethod] Selects the boot method for the virtual machine.
  /// [cloudServicesNetworkAttachment] The cloud service network that provides platform-level services for the virtual machine.
  /// [clusterId] The resource ID of the cluster the virtual machine is created for.
  /// [consoleExtendedLocation] The extended location to use for creation of a VM console resource.
  /// [cpuCores] The number of CPU cores in the virtual machine.
  /// [detailedStatus] The more detailed status of the virtual machine.
  /// [detailedStatusMessage] The descriptive message about the current detailed status.
  /// [etag] Resource ETag.
  /// [extendedLocation] The extended location of the cluster associated with the resource.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [isolateEmulatorThread] Field Deprecated, the value will be ignored if provided. The indicator of whether one of the specified CPU cores is isolated to run the emulator thread for this virtual machine.
  /// [location] The geo-location where the resource lives
  /// [memorySizeGB] The memory size of the virtual machine. Allocations are measured in gibibytes.
  /// [name] The name of the resource
  /// [networkAttachments] The list of network attachments to the virtual machine.
  /// [networkData] The Base64 encoded cloud-init network data.
  /// [placementHints] The scheduling hints for the virtual machine.
  /// [powerState] The power state of the virtual machine.
  /// [provisioningState] The provisioning state of the virtual machine.
  /// [sshPublicKeys] The list of ssh public keys. Each key will be added to the virtual machine using the cloud-init ssh_authorized_keys mechanism for the adminUsername.
  /// [storageProfile] The storage profile that specifies size and other parameters about the disks related to the virtual machine.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [userData] The Base64 encoded cloud-init user data.
  /// [virtioInterface] Field Deprecated, use virtualizationModel instead. The type of the virtio interface.
  /// [vmDeviceModel] The type of the device model to use.
  /// [vmImage] The virtual machine image that is currently provisioned to the OS disk, using the full url and tag notation used to pull the image.
  /// [vmImageRepositoryCredentials] The credentials used to login to the image repository that has access to the specified image.
  /// [volumes] The resource IDs of volumes that are attached to the virtual machine.
  new({
    this.adminUsername,
    this.availabilityZone,
    this.azureApiVersion,
    this.bareMetalMachineId,
    String? bootMethod,
    this.cloudServicesNetworkAttachment,
    this.clusterId,
    this.consoleExtendedLocation,
    this.cpuCores,
    this.detailedStatus,
    this.detailedStatusMessage,
    this.etag,
    this.extendedLocation,
    this.id,
    String? isolateEmulatorThread,
    this.location,
    this.memorySizeGB,
    this.name,
    this.networkAttachments,
    this.networkData,
    this.placementHints,
    this.powerState,
    this.provisioningState,
    this.sshPublicKeys,
    this.storageProfile,
    this.systemData,
    this.tags,
    this.type,
    this.userData,
    String? virtioInterface,
    String? vmDeviceModel,
    this.vmImage,
    this.vmImageRepositoryCredentials,
    this.volumes,
  }) : bootMethod = bootMethod ?? 'UEFI',
       isolateEmulatorThread = isolateEmulatorThread ?? 'True',
       virtioInterface = virtioInterface ?? 'Modern',
       vmDeviceModel = vmDeviceModel ?? 'T2';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUsername': ?adminUsername,
      'availabilityZone': ?availabilityZone,
      'azureApiVersion': ?azureApiVersion,
      'bareMetalMachineId': ?bareMetalMachineId,
      'bootMethod': ?bootMethod,
      'cloudServicesNetworkAttachment': ?cloudServicesNetworkAttachment
          ?.toMap(),
      'clusterId': ?clusterId,
      'consoleExtendedLocation': ?consoleExtendedLocation?.toMap(),
      'cpuCores': ?cpuCores,
      'detailedStatus': ?detailedStatus,
      'detailedStatusMessage': ?detailedStatusMessage,
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'isolateEmulatorThread': ?isolateEmulatorThread,
      'location': ?location,
      'memorySizeGB': ?memorySizeGB,
      'name': ?name,
      'networkAttachments': ?switch (networkAttachments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkAttachmentResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'networkData': ?networkData,
      'placementHints': ?switch (placementHints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualMachinePlacementHintResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'powerState': ?powerState,
      'provisioningState': ?provisioningState,
      'sshPublicKeys': ?switch (sshPublicKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SshPublicKeyResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'storageProfile': ?storageProfile?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'userData': ?userData,
      'virtioInterface': ?virtioInterface,
      'vmDeviceModel': ?vmDeviceModel,
      'vmImage': ?vmImage,
      'vmImageRepositoryCredentials': ?vmImageRepositoryCredentials?.toMap(),
      'volumes': ?volumes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUsername: pulumi.decodeOptional(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      bareMetalMachineId: pulumi.decodeOptional(
        map['bareMetalMachineId'],
        pulumi.decodeString,
      ),
      bootMethod: pulumi.decodeOptional(map['bootMethod'], pulumi.decodeString),
      cloudServicesNetworkAttachment: pulumi.decodeNullableObject(
        map['cloudServicesNetworkAttachment'],
        NetworkAttachmentResponse.fromMap,
      ),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      consoleExtendedLocation: pulumi.decodeNullableObject(
        map['consoleExtendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      cpuCores: pulumi.decodeOptional(map['cpuCores'], pulumi.decodeNumber),
      detailedStatus: pulumi.decodeOptional(
        map['detailedStatus'],
        pulumi.decodeString,
      ),
      detailedStatusMessage: pulumi.decodeOptional(
        map['detailedStatusMessage'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isolateEmulatorThread: pulumi.decodeOptional(
        map['isolateEmulatorThread'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      memorySizeGB: pulumi.decodeOptional(
        map['memorySizeGB'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkAttachments: pulumi.decodeOptional(
        map['networkAttachments'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkAttachmentResponse.fromMap),
      ),
      networkData: pulumi.decodeOptional(
        map['networkData'],
        pulumi.decodeString,
      ),
      placementHints: pulumi.decodeOptional(
        map['placementHints'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachinePlacementHintResponse.fromMap,
        ),
      ),
      powerState: pulumi.decodeOptional(map['powerState'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sshPublicKeys: pulumi.decodeOptional(
        map['sshPublicKeys'],
        (value) => pulumi.decodeObjectList(value, SshPublicKeyResponse.fromMap),
      ),
      storageProfile: pulumi.decodeNullableObject(
        map['storageProfile'],
        StorageProfileResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userData: pulumi.decodeOptional(map['userData'], pulumi.decodeString),
      virtioInterface: pulumi.decodeOptional(
        map['virtioInterface'],
        pulumi.decodeString,
      ),
      vmDeviceModel: pulumi.decodeOptional(
        map['vmDeviceModel'],
        pulumi.decodeString,
      ),
      vmImage: pulumi.decodeOptional(map['vmImage'], pulumi.decodeString),
      vmImageRepositoryCredentials: pulumi.decodeNullableObject(
        map['vmImageRepositoryCredentials'],
        ImageRepositoryCredentialsResponse.fromMap,
      ),
      volumes: pulumi.decodeOptional(
        map['volumes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
