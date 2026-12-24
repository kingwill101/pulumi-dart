// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_from_machine_image_advanced_machine_features.dart';
import 'instance_from_machine_image_confidential_instance_config.dart';
import 'instance_from_machine_image_guest_accelerator.dart';
import 'instance_from_machine_image_instance_encryption_key.dart';
import 'instance_from_machine_image_network_interface.dart';
import 'instance_from_machine_image_network_performance_config.dart';
import 'instance_from_machine_image_params.dart';
import 'instance_from_machine_image_reservation_affinity.dart';
import 'instance_from_machine_image_scheduling.dart';
import 'instance_from_machine_image_service_account.dart';
import 'instance_from_machine_image_shielded_instance_config.dart';
import 'instance_from_machine_image_source_machine_image_encryption_key.dart';
import 'instance_from_machine_image_workload_identity_config.dart';

/// {@template pulumi_compute_instance_from_machine_image_instance_from_machine_image_args_doc}
/// The set of arguments for InstanceFromMachineImage.
/// {@endtemplate}
/// {@macro pulumi_compute_instance_from_machine_image_instance_from_machine_image_args_doc}
class const InstanceFromMachineImageArgs({
  /// Controls for advanced machine-related behavior features.
  final pulumi.Input<InstanceFromMachineImageAdvancedMachineFeatures?>?
  advancedMachineFeatures,

  /// If true, allows Terraform to stop the instance to update its properties. If you try to update a property that requires stopping the instance without setting this field, the update will fail.
  final pulumi.Input<bool?>? allowStoppingForUpdate,

  /// Whether sending and receiving of packets with non-matching source or destination IPs is allowed.
  final pulumi.Input<bool?>? canIpForward,

  /// The Confidential VM config being used by the instance.  onHostMaintenance has to be set to TERMINATE or this will fail to create.
  final pulumi.Input<InstanceFromMachineImageConfidentialInstanceConfig?>?
  confidentialInstanceConfig,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether deletion protection is enabled on this instance.
  final pulumi.Input<bool?>? deletionProtection,

  /// A brief description of the resource.
  final pulumi.Input<String?>? description,

  /// Desired status of the instance. Either "RUNNING", "SUSPENDED" or "TERMINATED".
  final pulumi.Input<String?>? desiredStatus,

  /// Whether the instance has virtual displays enabled.
  final pulumi.Input<bool?>? enableDisplay,

  /// Specifies whether the disks restored from source snapshots or source machine image should erase Windows specific VSS signature.
  final pulumi.Input<bool?>? eraseWindowsVssSignature,

  /// List of the type and count of accelerator cards attached to the instance.
  final pulumi.Input<List<InstanceFromMachineImageGuestAccelerator>?>?
  guestAccelerators,

  /// A custom hostname for the instance. Must be a fully qualified DNS name and RFC-1035-valid. Valid format is a series of labels 1-63 characters long matching the regular expression a-z, concatenated with periods. The entire hostname must not exceed 253 characters. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? hostname,

  /// Encryption key used to provide data encryption on the given instance.
  final pulumi.Input<InstanceFromMachineImageInstanceEncryptionKey?>?
  instanceEncryptionKey,

  /// Action to be taken when a customer's encryption key is revoked. Supports "STOP" and "NONE", with "NONE" being the default.
  final pulumi.Input<String?>? keyRevocationActionType,

  /// A set of key/value label pairs assigned to the instance.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field 'effective_labels' for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The machine type to create.
  final pulumi.Input<String?>? machineType,

  /// Metadata key/value pairs made available within the instance.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Metadata startup scripts made available within the instance.
  final pulumi.Input<String?>? metadataStartupScript,

  /// The minimum CPU platform specified for the VM instance.
  final pulumi.Input<String?>? minCpuPlatform,

  /// A unique name for the resource, required by GCE.
  /// Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The networks attached to the instance.
  final pulumi.Input<List<InstanceFromMachineImageNetworkInterface>?>?
  networkInterfaces,

  /// Configures network performance settings for the instance. If not specified, the instance will be created with its default network performance configuration.
  final pulumi.Input<InstanceFromMachineImageNetworkPerformanceConfig?>?
  networkPerformanceConfig,

  /// Stores additional params passed with the request, but not persisted as part of resource payload.
  final pulumi.Input<InstanceFromMachineImageParams?>? params,

  /// Partner Metadata Map made available within the instance.
  final pulumi.Input<Map<String, String>?>? partnerMetadata,

  /// The ID of the project in which the resource belongs. If selfLink is provided, this value is ignored. If neither selfLink nor project are provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Specifies the reservations that this instance can consume from.
  final pulumi.Input<InstanceFromMachineImageReservationAffinity?>?
  reservationAffinity,

  /// A list of selfLinks of resource policies to attach to the instance. Currently a max of 1 resource policy is supported.
  final pulumi.Input<String?>? resourcePolicies,

  /// The scheduling strategy being used by the instance.
  final pulumi.Input<InstanceFromMachineImageScheduling?>? scheduling,

  /// The service account to attach to the instance.
  final pulumi.Input<InstanceFromMachineImageServiceAccount?>? serviceAccount,

  /// The shielded vm config being used by the instance.
  final pulumi.Input<InstanceFromMachineImageShieldedInstanceConfig?>?
  shieldedInstanceConfig,

  /// Name or self link of a machine
  /// image to create the instance based on.
  ///
  /// - - -
  required final pulumi.Input<String> sourceMachineImage,

  /// Encryption key for the source machine image.
  final pulumi.Input<InstanceFromMachineImageSourceMachineImageEncryptionKey?>?
  sourceMachineImageEncryptionKey,

  /// The list of tags attached to the instance.
  final pulumi.Input<List<String>?>? tags,

  /// Workload identity config.
  final pulumi.Input<InstanceFromMachineImageWorkloadIdentityConfig?>?
  workloadIdentityConfig,

  /// The zone that the machine should be created in. If not
  /// set, the provider zone is used.
  ///
  /// * `network_interface.enable_vpc_scoped_dns` - (Optional) If true, DNS resolution will be enabled over this interface. Only valid with `networkAttachment`.
  ///
  /// * `network_interface.service_class_id` - (Optional) Producer Service's Service class Id for the region of this network interface. Can only be used with `networkAttachment`. It is not possible to use on its own; however, `networkAttachment` can be used without `serviceClassId`.
  ///
  /// In addition to these, most* arguments from `gcp.compute.Instance` are supported
  /// as a way to override the properties in the machine image. All exported attributes
  /// from `gcp.compute.Instance` are likewise exported here.
  ///
  /// &gt; **Warning:** *Due to API limitations, disk overrides are currently disabled. This includes the "bootDisk", "attachedDisk", and "scratchDisk" fields.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedMachineFeatures':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromMachineImageAdvancedMachineFeatures,
            Map<String, dynamic>
          >(advancedMachineFeatures, (value) => value.toMap()),
      'allowStoppingForUpdate': ?allowStoppingForUpdate,
      'canIpForward': ?canIpForward,
      'confidentialInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromMachineImageConfidentialInstanceConfig,
            Map<String, dynamic>
          >(confidentialInstanceConfig, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'description': ?description,
      'desiredStatus': ?desiredStatus,
      'enableDisplay': ?enableDisplay,
      'eraseWindowsVssSignature': ?eraseWindowsVssSignature,
      'guestAccelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceFromMachineImageGuestAccelerator>,
            List<Map<String, dynamic>>
          >(
            guestAccelerators,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceFromMachineImageGuestAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hostname': ?hostname,
      'instanceEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromMachineImageInstanceEncryptionKey,
            Map<String, dynamic>
          >(instanceEncryptionKey, (value) => value.toMap()),
      'keyRevocationActionType': ?keyRevocationActionType,
      'labels': ?labels,
      'machineType': ?machineType,
      'metadata': ?metadata,
      'metadataStartupScript': ?metadataStartupScript,
      'minCpuPlatform': ?minCpuPlatform,
      'name': ?name,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceFromMachineImageNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceFromMachineImageNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkPerformanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromMachineImageNetworkPerformanceConfig,
            Map<String, dynamic>
          >(networkPerformanceConfig, (value) => value.toMap()),
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromMachineImageParams,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
      'partnerMetadata': ?partnerMetadata,
      'project': ?project,
      'reservationAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromMachineImageReservationAffinity,
            Map<String, dynamic>
          >(reservationAffinity, (value) => value.toMap()),
      'resourcePolicies': ?resourcePolicies,
      'scheduling':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromMachineImageScheduling,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'serviceAccount':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromMachineImageServiceAccount,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
      'shieldedInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromMachineImageShieldedInstanceConfig,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'sourceMachineImage': sourceMachineImage,
      'sourceMachineImageEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromMachineImageSourceMachineImageEncryptionKey,
            Map<String, dynamic>
          >(sourceMachineImageEncryptionKey, (value) => value.toMap()),
      'tags': ?tags,
      'workloadIdentityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromMachineImageWorkloadIdentityConfig,
            Map<String, dynamic>
          >(workloadIdentityConfig, (value) => value.toMap()),
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedMachineFeatures: pulumi.decodeOptionalObjectInput(
        map['advancedMachineFeatures'],
        InstanceFromMachineImageAdvancedMachineFeatures.fromMap,
      ),
      allowStoppingForUpdate: pulumi.decodeOptionalInput(
        map['allowStoppingForUpdate'],
        pulumi.decodeBool,
      ),
      canIpForward: pulumi.decodeOptionalInput(
        map['canIpForward'],
        pulumi.decodeBool,
      ),
      confidentialInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['confidentialInstanceConfig'],
        InstanceFromMachineImageConfidentialInstanceConfig.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      desiredStatus: pulumi.decodeOptionalInput(
        map['desiredStatus'],
        pulumi.decodeString,
      ),
      enableDisplay: pulumi.decodeOptionalInput(
        map['enableDisplay'],
        pulumi.decodeBool,
      ),
      eraseWindowsVssSignature: pulumi.decodeOptionalInput(
        map['eraseWindowsVssSignature'],
        pulumi.decodeBool,
      ),
      guestAccelerators: pulumi.decodeOptionalInput(
        map['guestAccelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceFromMachineImageGuestAccelerator.fromMap,
        ),
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      instanceEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['instanceEncryptionKey'],
        InstanceFromMachineImageInstanceEncryptionKey.fromMap,
      ),
      keyRevocationActionType: pulumi.decodeOptionalInput(
        map['keyRevocationActionType'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metadataStartupScript: pulumi.decodeOptionalInput(
        map['metadataStartupScript'],
        pulumi.decodeString,
      ),
      minCpuPlatform: pulumi.decodeOptionalInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceFromMachineImageNetworkInterface.fromMap,
        ),
      ),
      networkPerformanceConfig: pulumi.decodeOptionalObjectInput(
        map['networkPerformanceConfig'],
        InstanceFromMachineImageNetworkPerformanceConfig.fromMap,
      ),
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        InstanceFromMachineImageParams.fromMap,
      ),
      partnerMetadata: pulumi.decodeOptionalInput(
        map['partnerMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reservationAffinity: pulumi.decodeOptionalObjectInput(
        map['reservationAffinity'],
        InstanceFromMachineImageReservationAffinity.fromMap,
      ),
      resourcePolicies: pulumi.decodeOptionalInput(
        map['resourcePolicies'],
        pulumi.decodeString,
      ),
      scheduling: pulumi.decodeOptionalObjectInput(
        map['scheduling'],
        InstanceFromMachineImageScheduling.fromMap,
      ),
      serviceAccount: pulumi.decodeOptionalObjectInput(
        map['serviceAccount'],
        InstanceFromMachineImageServiceAccount.fromMap,
      ),
      shieldedInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['shieldedInstanceConfig'],
        InstanceFromMachineImageShieldedInstanceConfig.fromMap,
      ),
      sourceMachineImage: pulumi.decodeInput(
        map['sourceMachineImage'],
        pulumi.decodeString,
      ),
      sourceMachineImageEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['sourceMachineImageEncryptionKey'],
        InstanceFromMachineImageSourceMachineImageEncryptionKey.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workloadIdentityConfig: pulumi.decodeOptionalObjectInput(
        map['workloadIdentityConfig'],
        InstanceFromMachineImageWorkloadIdentityConfig.fromMap,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
