// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_launch_template_block_device_mapping.dart';
import 'get_launch_template_capacity_reservation_specification.dart';
import 'get_launch_template_cpu_option.dart';
import 'get_launch_template_credit_specification.dart';
import 'get_launch_template_enclave_option.dart';
import 'get_launch_template_filter.dart';
import 'get_launch_template_hibernation_option.dart';
import 'get_launch_template_iam_instance_profile.dart';
import 'get_launch_template_instance_market_option.dart';
import 'get_launch_template_instance_requirement.dart';
import 'get_launch_template_license_specification.dart';
import 'get_launch_template_maintenance_option.dart';
import 'get_launch_template_metadata_option.dart';
import 'get_launch_template_monitoring.dart';
import 'get_launch_template_network_interface.dart';
import 'get_launch_template_network_performance_option.dart';
import 'get_launch_template_placement.dart';
import 'get_launch_template_private_dns_name_option.dart';
import 'get_launch_template_secondary_interface.dart';
import 'get_launch_template_tag_specification.dart';

/// Result data returned by getLaunchTemplate.
class const GetLaunchTemplateResult({
  final String? arn,
  final List<GetLaunchTemplateBlockDeviceMapping>? blockDeviceMappings,
  final List<GetLaunchTemplateCapacityReservationSpecification>?
  capacityReservationSpecifications,
  final List<GetLaunchTemplateCpuOption>? cpuOptions,
  final List<GetLaunchTemplateCreditSpecification>? creditSpecifications,
  final int? defaultVersion,
  final String? description,
  final bool? disableApiStop,
  final bool? disableApiTermination,
  final String? ebsOptimized,
  final List<GetLaunchTemplateEnclaveOption>? enclaveOptions,
  final List<GetLaunchTemplateFilter>? filters,
  final List<GetLaunchTemplateHibernationOption>? hibernationOptions,
  final List<GetLaunchTemplateIamInstanceProfile>? iamInstanceProfiles,

  /// ID of the launch template.
  final String? id,
  final String? imageId,
  final String? instanceInitiatedShutdownBehavior,
  final List<GetLaunchTemplateInstanceMarketOption>? instanceMarketOptions,
  final List<GetLaunchTemplateInstanceRequirement>? instanceRequirements,
  final String? instanceType,
  final String? kernelId,
  final String? keyName,
  final int? latestVersion,
  final List<GetLaunchTemplateLicenseSpecification>? licenseSpecifications,
  final List<GetLaunchTemplateMaintenanceOption>? maintenanceOptions,
  final List<GetLaunchTemplateMetadataOption>? metadataOptions,
  final List<GetLaunchTemplateMonitoring>? monitorings,
  final String? name,
  final List<GetLaunchTemplateNetworkInterface>? networkInterfaces,
  final List<GetLaunchTemplateNetworkPerformanceOption>?
  networkPerformanceOptions,
  final List<GetLaunchTemplatePlacement>? placements,
  final List<GetLaunchTemplatePrivateDnsNameOption>? privateDnsNameOptions,
  final String? ramDiskId,
  final String? region,
  final List<GetLaunchTemplateSecondaryInterface>? secondaryInterfaces,
  final List<String>? securityGroupNames,
  final List<GetLaunchTemplateTagSpecification>? tagSpecifications,
  final Map<String, String>? tags,
  final String? userData,
  final List<String>? vpcSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'blockDeviceMappings': ?switch (blockDeviceMappings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateBlockDeviceMapping,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'capacityReservationSpecifications':
          ?switch (capacityReservationSpecifications) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetLaunchTemplateCapacityReservationSpecification,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'cpuOptions': ?switch (cpuOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateCpuOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'creditSpecifications': ?switch (creditSpecifications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateCreditSpecification,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'defaultVersion': ?defaultVersion,
      'description': ?description,
      'disableApiStop': ?disableApiStop,
      'disableApiTermination': ?disableApiTermination,
      'ebsOptimized': ?ebsOptimized,
      'enclaveOptions': ?switch (enclaveOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateEnclaveOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'hibernationOptions': ?switch (hibernationOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateHibernationOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'iamInstanceProfiles': ?switch (iamInstanceProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateIamInstanceProfile,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'imageId': ?imageId,
      'instanceInitiatedShutdownBehavior': ?instanceInitiatedShutdownBehavior,
      'instanceMarketOptions': ?switch (instanceMarketOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateInstanceMarketOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'instanceRequirements': ?switch (instanceRequirements) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateInstanceRequirement,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'instanceType': ?instanceType,
      'kernelId': ?kernelId,
      'keyName': ?keyName,
      'latestVersion': ?latestVersion,
      'licenseSpecifications': ?switch (licenseSpecifications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateLicenseSpecification,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'maintenanceOptions': ?switch (maintenanceOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateMaintenanceOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'metadataOptions': ?switch (metadataOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateMetadataOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'monitorings': ?switch (monitorings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateMonitoring,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'networkInterfaces': ?switch (networkInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateNetworkInterface,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'networkPerformanceOptions': ?switch (networkPerformanceOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateNetworkPerformanceOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'placements': ?switch (placements) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplatePlacement,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'privateDnsNameOptions': ?switch (privateDnsNameOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplatePrivateDnsNameOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ramDiskId': ?ramDiskId,
      'region': ?region,
      'secondaryInterfaces': ?switch (secondaryInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateSecondaryInterface,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'securityGroupNames': ?securityGroupNames,
      'tagSpecifications': ?switch (tagSpecifications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLaunchTemplateTagSpecification,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'userData': ?userData,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      blockDeviceMappings: pulumi.decodeOptional(
        map['blockDeviceMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateBlockDeviceMapping.fromMap,
        ),
      ),
      capacityReservationSpecifications: pulumi.decodeOptional(
        map['capacityReservationSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateCapacityReservationSpecification.fromMap,
        ),
      ),
      cpuOptions: pulumi.decodeOptional(
        map['cpuOptions'],
        (value) =>
            pulumi.decodeObjectList(value, GetLaunchTemplateCpuOption.fromMap),
      ),
      creditSpecifications: pulumi.decodeOptional(
        map['creditSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateCreditSpecification.fromMap,
        ),
      ),
      defaultVersion: pulumi.decodeOptional(
        map['defaultVersion'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disableApiStop: pulumi.decodeOptional(
        map['disableApiStop'],
        pulumi.decodeBool,
      ),
      disableApiTermination: pulumi.decodeOptional(
        map['disableApiTermination'],
        pulumi.decodeBool,
      ),
      ebsOptimized: pulumi.decodeOptional(
        map['ebsOptimized'],
        pulumi.decodeString,
      ),
      enclaveOptions: pulumi.decodeOptional(
        map['enclaveOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateEnclaveOption.fromMap,
        ),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetLaunchTemplateFilter.fromMap),
      ),
      hibernationOptions: pulumi.decodeOptional(
        map['hibernationOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateHibernationOption.fromMap,
        ),
      ),
      iamInstanceProfiles: pulumi.decodeOptional(
        map['iamInstanceProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateIamInstanceProfile.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageId: pulumi.decodeOptional(map['imageId'], pulumi.decodeString),
      instanceInitiatedShutdownBehavior: pulumi.decodeOptional(
        map['instanceInitiatedShutdownBehavior'],
        pulumi.decodeString,
      ),
      instanceMarketOptions: pulumi.decodeOptional(
        map['instanceMarketOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateInstanceMarketOption.fromMap,
        ),
      ),
      instanceRequirements: pulumi.decodeOptional(
        map['instanceRequirements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateInstanceRequirement.fromMap,
        ),
      ),
      instanceType: pulumi.decodeOptional(
        map['instanceType'],
        pulumi.decodeString,
      ),
      kernelId: pulumi.decodeOptional(map['kernelId'], pulumi.decodeString),
      keyName: pulumi.decodeOptional(map['keyName'], pulumi.decodeString),
      latestVersion: pulumi.decodeOptional(
        map['latestVersion'],
        pulumi.decodeInt,
      ),
      licenseSpecifications: pulumi.decodeOptional(
        map['licenseSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateLicenseSpecification.fromMap,
        ),
      ),
      maintenanceOptions: pulumi.decodeOptional(
        map['maintenanceOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateMaintenanceOption.fromMap,
        ),
      ),
      metadataOptions: pulumi.decodeOptional(
        map['metadataOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateMetadataOption.fromMap,
        ),
      ),
      monitorings: pulumi.decodeOptional(
        map['monitorings'],
        (value) =>
            pulumi.decodeObjectList(value, GetLaunchTemplateMonitoring.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptional(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateNetworkInterface.fromMap,
        ),
      ),
      networkPerformanceOptions: pulumi.decodeOptional(
        map['networkPerformanceOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateNetworkPerformanceOption.fromMap,
        ),
      ),
      placements: pulumi.decodeOptional(
        map['placements'],
        (value) =>
            pulumi.decodeObjectList(value, GetLaunchTemplatePlacement.fromMap),
      ),
      privateDnsNameOptions: pulumi.decodeOptional(
        map['privateDnsNameOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplatePrivateDnsNameOption.fromMap,
        ),
      ),
      ramDiskId: pulumi.decodeOptional(map['ramDiskId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      secondaryInterfaces: pulumi.decodeOptional(
        map['secondaryInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateSecondaryInterface.fromMap,
        ),
      ),
      securityGroupNames: pulumi.decodeOptional(
        map['securityGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagSpecifications: pulumi.decodeOptional(
        map['tagSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateTagSpecification.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userData: pulumi.decodeOptional(map['userData'], pulumi.decodeString),
      vpcSecurityGroupIds: pulumi.decodeOptional(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
