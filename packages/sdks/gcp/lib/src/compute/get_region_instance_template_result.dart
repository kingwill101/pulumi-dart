// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_instance_template_advanced_machine_feature.dart';
import 'get_region_instance_template_confidential_instance_config.dart';
import 'get_region_instance_template_disk.dart';
import 'get_region_instance_template_guest_accelerator.dart';
import 'get_region_instance_template_network_interface.dart';
import 'get_region_instance_template_network_performance_config.dart';
import 'get_region_instance_template_reservation_affinity.dart';
import 'get_region_instance_template_scheduling.dart';
import 'get_region_instance_template_service_account.dart';
import 'get_region_instance_template_shielded_instance_config.dart';
import 'get_region_instance_template_workload_identity_config.dart';

/// Result data returned by getRegionInstanceTemplate.
class const GetRegionInstanceTemplateResult({
  final List<GetRegionInstanceTemplateAdvancedMachineFeature>?
  advancedMachineFeatures,

  /// Whether to allow sending and receiving of
  /// packets with non-matching source or destination IPs. This defaults to false.
  final bool? canIpForward,

  /// Enable [Confidential Mode](https://cloud.google.com/compute/confidential-vm/docs/about-cvm) on this VM. Structure is documented below
  final List<GetRegionInstanceTemplateConfidentialInstanceConfig>?
  confidentialInstanceConfigs,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,
  final String? deletionPolicy,

  /// A brief description of this resource.
  final String? description,

  /// Disks to attach to instances created from this template.
  /// This can be specified multiple times for multiple disks. Structure is
  /// documented below.
  final List<GetRegionInstanceTemplateDisk>? disks,
  final Map<String, String>? effectiveLabels,

  /// Enable [Virtual Displays](https://cloud.google.com/compute/docs/instances/enable-instance-virtual-display#verify_display_driver) on this instance.
  /// **Note**: `allowStoppingForUpdate` must be set to true in order to update this field.
  final bool? enableDisplay,
  final String? filter,

  /// List of the type and count of accelerator cards attached to the instance. Structure documented below.
  final List<GetRegionInstanceTemplateGuestAccelerator>? guestAccelerators,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A brief description to use for instances
  /// created from this template.
  final String? instanceDescription,

  /// Action to be taken when a customer's encryption key is revoked.
  final String? keyRevocationActionType,

  /// (Optional) A set of ket/value label pairs to assign to disk created from
  /// this template
  final Map<String, String>? labels,

  /// The machine type to create.
  final String? machineType,

  /// Metadata key/value pairs to make available from
  /// within instances created from this template.
  final Map<String, String>? metadata,

  /// The unique fingerprint of the metadata.
  final String? metadataFingerprint,

  /// An alternative to using the
  /// startup-script metadata key, mostly to match the computeInstance resource.
  /// This replaces the startup-script metadata key on the created instance and
  /// thus the two mechanisms are not allowed to be used simultaneously.
  final String? metadataStartupScript,

  /// Specifies a minimum CPU platform. Applicable values are the friendly names of CPU platforms, such as
  /// `Intel Haswell` or `Intel Skylake`. See the complete list [here](https://cloud.google.com/compute/docs/instances/specify-min-cpu-platform).
  final String? minCpuPlatform,
  final bool? mostRecent,

  /// The name of the instance template. If you leave
  /// this blank, Terraform will auto-generate a unique name.
  final String? name,

  /// Creates a unique name beginning with the specified
  /// prefix. Conflicts with `name`.
  final String? namePrefix,

  /// Networks to attach to instances created from
  /// this template. This can be specified multiple times for multiple networks.
  /// Structure is documented below.
  final List<GetRegionInstanceTemplateNetworkInterface>? networkInterfaces,

  /// The network performance configuration setting
  /// for the instance, if set. Structure is documented below.
  final List<GetRegionInstanceTemplateNetworkPerformanceConfig>?
  networkPerformanceConfigs,
  final String? numericId,
  final Map<String, String>? partnerMetadata,

  /// The ID of the project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? region,
  final List<GetRegionInstanceTemplateReservationAffinity>?
  reservationAffinities,
  final Map<String, String>? resourceManagerTags,

  /// (Optional) -- A list of short names of resource policies to attach to this disk for automatic snapshot creations. Currently a max of 1 resource policy is supported.
  final List<String>? resourcePolicies,

  /// The scheduling strategy to use. More details about
  /// this configuration option are detailed below.
  final List<GetRegionInstanceTemplateScheduling>? schedulings,

  /// The URI of the created resource.
  final String? selfLink,

  /// Service account to attach to the instance. Structure is documented below.
  final List<GetRegionInstanceTemplateServiceAccount>? serviceAccounts,

  /// Enable [Shielded VM](https://cloud.google.com/security/shielded-cloud/shielded-vm) on this instance. Shielded VM provides verifiable integrity to prevent against malware and rootkits. Defaults to disabled. Structure is documented below.
  /// **Note**: `shieldedInstanceConfig` can only be used with boot images with shielded vm support. See the complete list [here](https://cloud.google.com/compute/docs/images#shielded-images).
  final List<GetRegionInstanceTemplateShieldedInstanceConfig>?
  shieldedInstanceConfigs,

  /// Tags to attach to the instance.
  final List<String>? tags,

  /// The unique fingerprint of the tags.
  final String? tagsFingerprint,
  final List<GetRegionInstanceTemplateWorkloadIdentityConfig>?
  workloadIdentityConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedMachineFeatures': ?switch (advancedMachineFeatures) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceTemplateAdvancedMachineFeature,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'canIpForward': ?canIpForward,
      'confidentialInstanceConfigs': ?switch (confidentialInstanceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceTemplateConfidentialInstanceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'disks': ?switch (disks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceTemplateDisk,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'effectiveLabels': ?effectiveLabels,
      'enableDisplay': ?enableDisplay,
      'filter': ?filter,
      'guestAccelerators': ?switch (guestAccelerators) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceTemplateGuestAccelerator,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'instanceDescription': ?instanceDescription,
      'keyRevocationActionType': ?keyRevocationActionType,
      'labels': ?labels,
      'machineType': ?machineType,
      'metadata': ?metadata,
      'metadataFingerprint': ?metadataFingerprint,
      'metadataStartupScript': ?metadataStartupScript,
      'minCpuPlatform': ?minCpuPlatform,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'networkInterfaces': ?switch (networkInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceTemplateNetworkInterface,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'networkPerformanceConfigs': ?switch (networkPerformanceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceTemplateNetworkPerformanceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'numericId': ?numericId,
      'partnerMetadata': ?partnerMetadata,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'region': ?region,
      'reservationAffinities': ?switch (reservationAffinities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceTemplateReservationAffinity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceManagerTags': ?resourceManagerTags,
      'resourcePolicies': ?resourcePolicies,
      'schedulings': ?switch (schedulings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceTemplateScheduling,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'selfLink': ?selfLink,
      'serviceAccounts': ?switch (serviceAccounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceTemplateServiceAccount,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'shieldedInstanceConfigs': ?switch (shieldedInstanceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceTemplateShieldedInstanceConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'tagsFingerprint': ?tagsFingerprint,
      'workloadIdentityConfigs': ?switch (workloadIdentityConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionInstanceTemplateWorkloadIdentityConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedMachineFeatures: pulumi.decodeOptional(
        map['advancedMachineFeatures'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceTemplateAdvancedMachineFeature.fromMap,
        ),
      ),
      canIpForward: pulumi.decodeOptional(
        map['canIpForward'],
        pulumi.decodeBool,
      ),
      confidentialInstanceConfigs: pulumi.decodeOptional(
        map['confidentialInstanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceTemplateConfidentialInstanceConfig.fromMap,
        ),
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disks: pulumi.decodeOptional(
        map['disks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceTemplateDisk.fromMap,
        ),
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enableDisplay: pulumi.decodeOptional(
        map['enableDisplay'],
        pulumi.decodeBool,
      ),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      guestAccelerators: pulumi.decodeOptional(
        map['guestAccelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceTemplateGuestAccelerator.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceDescription: pulumi.decodeOptional(
        map['instanceDescription'],
        pulumi.decodeString,
      ),
      keyRevocationActionType: pulumi.decodeOptional(
        map['keyRevocationActionType'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineType: pulumi.decodeOptional(
        map['machineType'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metadataFingerprint: pulumi.decodeOptional(
        map['metadataFingerprint'],
        pulumi.decodeString,
      ),
      metadataStartupScript: pulumi.decodeOptional(
        map['metadataStartupScript'],
        pulumi.decodeString,
      ),
      minCpuPlatform: pulumi.decodeOptional(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptional(map['namePrefix'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptional(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceTemplateNetworkInterface.fromMap,
        ),
      ),
      networkPerformanceConfigs: pulumi.decodeOptional(
        map['networkPerformanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceTemplateNetworkPerformanceConfig.fromMap,
        ),
      ),
      numericId: pulumi.decodeOptional(map['numericId'], pulumi.decodeString),
      partnerMetadata: pulumi.decodeOptional(
        map['partnerMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      reservationAffinities: pulumi.decodeOptional(
        map['reservationAffinities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceTemplateReservationAffinity.fromMap,
        ),
      ),
      resourceManagerTags: pulumi.decodeOptional(
        map['resourceManagerTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourcePolicies: pulumi.decodeOptional(
        map['resourcePolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      schedulings: pulumi.decodeOptional(
        map['schedulings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceTemplateScheduling.fromMap,
        ),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      serviceAccounts: pulumi.decodeOptional(
        map['serviceAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceTemplateServiceAccount.fromMap,
        ),
      ),
      shieldedInstanceConfigs: pulumi.decodeOptional(
        map['shieldedInstanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceTemplateShieldedInstanceConfig.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagsFingerprint: pulumi.decodeOptional(
        map['tagsFingerprint'],
        pulumi.decodeString,
      ),
      workloadIdentityConfigs: pulumi.decodeOptional(
        map['workloadIdentityConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceTemplateWorkloadIdentityConfig.fromMap,
        ),
      ),
    );
  }
}
