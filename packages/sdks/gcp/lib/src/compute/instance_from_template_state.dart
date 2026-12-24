// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_from_template_advanced_machine_features.dart';
import 'instance_from_template_attached_disk.dart';
import 'instance_from_template_boot_disk.dart';
import 'instance_from_template_confidential_instance_config.dart';
import 'instance_from_template_guest_accelerator.dart';
import 'instance_from_template_instance_encryption_key.dart';
import 'instance_from_template_network_interface.dart';
import 'instance_from_template_network_performance_config.dart';
import 'instance_from_template_params.dart';
import 'instance_from_template_reservation_affinity.dart';
import 'instance_from_template_scheduling.dart';
import 'instance_from_template_scratch_disk.dart';
import 'instance_from_template_service_account.dart';
import 'instance_from_template_shielded_instance_config.dart';
import 'instance_from_template_workload_identity_config.dart';

/// Input properties used for looking up and filtering InstanceFromTemplate resources.
class const InstanceFromTemplateState({
  /// Controls for advanced machine-related behavior features.
  final pulumi.Input<InstanceFromTemplateAdvancedMachineFeatures?>?
  advancedMachineFeatures,

  /// If true, allows Terraform to stop the instance to update its properties. If you try to update a property that requires stopping the instance without setting this field, the update will fail.
  final pulumi.Input<bool?>? allowStoppingForUpdate,

  /// List of disks attached to the instance
  final pulumi.Input<List<InstanceFromTemplateAttachedDisk>?>? attachedDisks,

  /// The boot disk for the instance.
  final pulumi.Input<InstanceFromTemplateBootDisk?>? bootDisk,

  /// Whether sending and receiving of packets with non-matching source or destination IPs is allowed.
  final pulumi.Input<bool?>? canIpForward,

  /// The Confidential VM config being used by the instance.  onHostMaintenance has to be set to TERMINATE or this will fail to create.
  final pulumi.Input<InstanceFromTemplateConfidentialInstanceConfig?>?
  confidentialInstanceConfig,

  /// The CPU platform used by this instance.
  final pulumi.Input<String?>? cpuPlatform,

  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// Current status of the instance.
  /// This could be one of the following values: PROVISIONING, STAGING, RUNNING, STOPPING, SUSPENDING, SUSPENDED, REPAIRING, and TERMINATED.
  /// For more information about the status of the instance, see [Instance life cycle](https://cloud.google.com/compute/docs/instances/instance-life-cycle).
  final pulumi.Input<String?>? currentStatus,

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

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Whether the instance has virtual displays enabled.
  final pulumi.Input<bool?>? enableDisplay,

  /// Specifies whether the disks restored from source snapshots or source machine image should erase Windows specific VSS signature.
  final pulumi.Input<bool?>? eraseWindowsVssSignature,

  /// List of the type and count of accelerator cards attached to the instance.
  final pulumi.Input<List<InstanceFromTemplateGuestAccelerator>?>?
  guestAccelerators,

  /// A custom hostname for the instance. Must be a fully qualified DNS name and RFC-1035-valid. Valid format is a series of labels 1-63 characters long matching the regular expression a-z, concatenated with periods. The entire hostname must not exceed 253 characters. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? hostname,

  /// Encryption key used to provide data encryption on the given instance.
  final pulumi.Input<InstanceFromTemplateInstanceEncryptionKey?>?
  instanceEncryptionKey,

  /// The server-assigned unique identifier of this instance.
  final pulumi.Input<String?>? instanceId,

  /// Action to be taken when a customer's encryption key is revoked. Supports "STOP" and "NONE", with "NONE" being the default.
  final pulumi.Input<String?>? keyRevocationActionType,

  /// The unique fingerprint of the labels.
  final pulumi.Input<String?>? labelFingerprint,

  /// A set of key/value label pairs assigned to the instance.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field 'effective_labels' for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The machine type to create.
  final pulumi.Input<String?>? machineType,

  /// Metadata key/value pairs made available within the instance.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The unique fingerprint of the metadata.
  final pulumi.Input<String?>? metadataFingerprint,

  /// Metadata startup scripts made available within the instance.
  final pulumi.Input<String?>? metadataStartupScript,

  /// The minimum CPU platform specified for the VM instance.
  final pulumi.Input<String?>? minCpuPlatform,

  /// A unique name for the resource, required by GCE.
  /// Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The networks attached to the instance.
  final pulumi.Input<List<InstanceFromTemplateNetworkInterface>?>?
  networkInterfaces,

  /// Configures network performance settings for the instance. If not specified, the instance will be created with its default network performance configuration.
  final pulumi.Input<InstanceFromTemplateNetworkPerformanceConfig?>?
  networkPerformanceConfig,

  /// Stores additional params passed with the request, but not persisted as part of resource payload.
  final pulumi.Input<InstanceFromTemplateParams?>? params,

  /// Partner Metadata Map made available within the instance.
  final pulumi.Input<Map<String, String>?>? partnerMetadata,

  /// The ID of the project in which the resource belongs. If selfLink is provided, this value is ignored. If neither selfLink nor project are provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Specifies the reservations that this instance can consume from.
  final pulumi.Input<InstanceFromTemplateReservationAffinity?>?
  reservationAffinity,

  /// A list of selfLinks of resource policies to attach to the instance. Currently a max of 1 resource policy is supported.
  final pulumi.Input<String?>? resourcePolicies,

  /// The scheduling strategy being used by the instance.
  final pulumi.Input<InstanceFromTemplateScheduling?>? scheduling,

  /// * `network_interface.alias_ip_range`
  /// * `network_interface.alias_ipv6_range` [Beta]
  /// * `network_interface.access_config`
  final pulumi.Input<List<InstanceFromTemplateScratchDisk>?>? scratchDisks,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// The service account to attach to the instance.
  final pulumi.Input<InstanceFromTemplateServiceAccount?>? serviceAccount,

  /// The shielded vm config being used by the instance.
  final pulumi.Input<InstanceFromTemplateShieldedInstanceConfig?>?
  shieldedInstanceConfig,

  /// Name or self link of an instance
  /// template to create the instance based on. It is recommended to reference
  /// instance templates through their unique id (`selfLinkUnique` attribute).
  ///
  /// - - -
  final pulumi.Input<String?>? sourceInstanceTemplate,

  /// The list of tags attached to the instance.
  final pulumi.Input<List<String>?>? tags,

  /// The unique fingerprint of the tags.
  final pulumi.Input<String?>? tagsFingerprint,

  /// Workload identity config.
  final pulumi.Input<InstanceFromTemplateWorkloadIdentityConfig?>?
  workloadIdentityConfig,

  /// The zone that the machine should be created in. If not
  /// set, the provider zone is used.
  ///
  /// In addition to these, all arguments from `gcp.compute.Instance` are supported
  /// as a way to override the properties in the template. All exported attributes
  /// from `gcp.compute.Instance` are likewise exported here.
  ///
  /// To support removal of Optional/Computed fields in Terraform 0.12 the following fields
  /// are marked [Attributes as Blocks](https://www.terraform.io/docs/configuration/attr-as-blocks.html):
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedMachineFeatures':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromTemplateAdvancedMachineFeatures,
            Map<String, dynamic>
          >(advancedMachineFeatures, (value) => value.toMap()),
      'allowStoppingForUpdate': ?allowStoppingForUpdate,
      'attachedDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceFromTemplateAttachedDisk>,
            List<Map<String, dynamic>>
          >(
            attachedDisks,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceFromTemplateAttachedDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bootDisk':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromTemplateBootDisk,
            Map<String, dynamic>
          >(bootDisk, (value) => value.toMap()),
      'canIpForward': ?canIpForward,
      'confidentialInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromTemplateConfidentialInstanceConfig,
            Map<String, dynamic>
          >(confidentialInstanceConfig, (value) => value.toMap()),
      'cpuPlatform': ?cpuPlatform,
      'creationTimestamp': ?creationTimestamp,
      'currentStatus': ?currentStatus,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'description': ?description,
      'desiredStatus': ?desiredStatus,
      'effectiveLabels': ?effectiveLabels,
      'enableDisplay': ?enableDisplay,
      'eraseWindowsVssSignature': ?eraseWindowsVssSignature,
      'guestAccelerators':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceFromTemplateGuestAccelerator>,
            List<Map<String, dynamic>>
          >(
            guestAccelerators,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceFromTemplateGuestAccelerator,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hostname': ?hostname,
      'instanceEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromTemplateInstanceEncryptionKey,
            Map<String, dynamic>
          >(instanceEncryptionKey, (value) => value.toMap()),
      'instanceId': ?instanceId,
      'keyRevocationActionType': ?keyRevocationActionType,
      'labelFingerprint': ?labelFingerprint,
      'labels': ?labels,
      'machineType': ?machineType,
      'metadata': ?metadata,
      'metadataFingerprint': ?metadataFingerprint,
      'metadataStartupScript': ?metadataStartupScript,
      'minCpuPlatform': ?minCpuPlatform,
      'name': ?name,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceFromTemplateNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceFromTemplateNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkPerformanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromTemplateNetworkPerformanceConfig,
            Map<String, dynamic>
          >(networkPerformanceConfig, (value) => value.toMap()),
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromTemplateParams,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
      'partnerMetadata': ?partnerMetadata,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'reservationAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromTemplateReservationAffinity,
            Map<String, dynamic>
          >(reservationAffinity, (value) => value.toMap()),
      'resourcePolicies': ?resourcePolicies,
      'scheduling':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromTemplateScheduling,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'scratchDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceFromTemplateScratchDisk>,
            List<Map<String, dynamic>>
          >(
            scratchDisks,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceFromTemplateScratchDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selfLink': ?selfLink,
      'serviceAccount':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromTemplateServiceAccount,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
      'shieldedInstanceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromTemplateShieldedInstanceConfig,
            Map<String, dynamic>
          >(shieldedInstanceConfig, (value) => value.toMap()),
      'sourceInstanceTemplate': ?sourceInstanceTemplate,
      'tags': ?tags,
      'tagsFingerprint': ?tagsFingerprint,
      'workloadIdentityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromTemplateWorkloadIdentityConfig,
            Map<String, dynamic>
          >(workloadIdentityConfig, (value) => value.toMap()),
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedMachineFeatures: pulumi.decodeOptionalObjectInput(
        map['advancedMachineFeatures'],
        InstanceFromTemplateAdvancedMachineFeatures.fromMap,
      ),
      allowStoppingForUpdate: pulumi.decodeOptionalInput(
        map['allowStoppingForUpdate'],
        pulumi.decodeBool,
      ),
      attachedDisks: pulumi.decodeOptionalInput(
        map['attachedDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceFromTemplateAttachedDisk.fromMap,
        ),
      ),
      bootDisk: pulumi.decodeOptionalObjectInput(
        map['bootDisk'],
        InstanceFromTemplateBootDisk.fromMap,
      ),
      canIpForward: pulumi.decodeOptionalInput(
        map['canIpForward'],
        pulumi.decodeBool,
      ),
      confidentialInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['confidentialInstanceConfig'],
        InstanceFromTemplateConfidentialInstanceConfig.fromMap,
      ),
      cpuPlatform: pulumi.decodeOptionalInput(
        map['cpuPlatform'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      currentStatus: pulumi.decodeOptionalInput(
        map['currentStatus'],
        pulumi.decodeString,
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
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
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
          InstanceFromTemplateGuestAccelerator.fromMap,
        ),
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      instanceEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['instanceEncryptionKey'],
        InstanceFromTemplateInstanceEncryptionKey.fromMap,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      keyRevocationActionType: pulumi.decodeOptionalInput(
        map['keyRevocationActionType'],
        pulumi.decodeString,
      ),
      labelFingerprint: pulumi.decodeOptionalInput(
        map['labelFingerprint'],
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
      metadataFingerprint: pulumi.decodeOptionalInput(
        map['metadataFingerprint'],
        pulumi.decodeString,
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
          InstanceFromTemplateNetworkInterface.fromMap,
        ),
      ),
      networkPerformanceConfig: pulumi.decodeOptionalObjectInput(
        map['networkPerformanceConfig'],
        InstanceFromTemplateNetworkPerformanceConfig.fromMap,
      ),
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        InstanceFromTemplateParams.fromMap,
      ),
      partnerMetadata: pulumi.decodeOptionalInput(
        map['partnerMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reservationAffinity: pulumi.decodeOptionalObjectInput(
        map['reservationAffinity'],
        InstanceFromTemplateReservationAffinity.fromMap,
      ),
      resourcePolicies: pulumi.decodeOptionalInput(
        map['resourcePolicies'],
        pulumi.decodeString,
      ),
      scheduling: pulumi.decodeOptionalObjectInput(
        map['scheduling'],
        InstanceFromTemplateScheduling.fromMap,
      ),
      scratchDisks: pulumi.decodeOptionalInput(
        map['scratchDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceFromTemplateScratchDisk.fromMap,
        ),
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeOptionalObjectInput(
        map['serviceAccount'],
        InstanceFromTemplateServiceAccount.fromMap,
      ),
      shieldedInstanceConfig: pulumi.decodeOptionalObjectInput(
        map['shieldedInstanceConfig'],
        InstanceFromTemplateShieldedInstanceConfig.fromMap,
      ),
      sourceInstanceTemplate: pulumi.decodeOptionalInput(
        map['sourceInstanceTemplate'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagsFingerprint: pulumi.decodeOptionalInput(
        map['tagsFingerprint'],
        pulumi.decodeString,
      ),
      workloadIdentityConfig: pulumi.decodeOptionalObjectInput(
        map['workloadIdentityConfig'],
        InstanceFromTemplateWorkloadIdentityConfig.fromMap,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
