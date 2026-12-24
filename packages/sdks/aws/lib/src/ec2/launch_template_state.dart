// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'launch_template_block_device_mapping.dart';
import 'launch_template_capacity_reservation_specification.dart';
import 'launch_template_cpu_options.dart';
import 'launch_template_credit_specification.dart';
import 'launch_template_enclave_options.dart';
import 'launch_template_hibernation_options.dart';
import 'launch_template_iam_instance_profile.dart';
import 'launch_template_instance_market_options.dart';
import 'launch_template_instance_requirements.dart';
import 'launch_template_license_specification.dart';
import 'launch_template_maintenance_options.dart';
import 'launch_template_metadata_options.dart';
import 'launch_template_monitoring.dart';
import 'launch_template_network_interface.dart';
import 'launch_template_network_performance_options.dart';
import 'launch_template_placement.dart';
import 'launch_template_private_dns_name_options.dart';
import 'launch_template_secondary_interface.dart';
import 'launch_template_tag_specification.dart';

/// Input properties used for looking up and filtering LaunchTemplate resources.
class const LaunchTemplateState({
  /// ARN of the launch template.
  final pulumi.Input<String?>? arn,

  /// Specify volumes to attach to the instance besides the volumes specified by the AMI.
  /// See Block Devices below for details.
  final pulumi.Input<List<LaunchTemplateBlockDeviceMapping>?>?
  blockDeviceMappings,

  /// Targeting for EC2 capacity reservations. See Capacity Reservation Specification below for more details.
  final pulumi.Input<LaunchTemplateCapacityReservationSpecification?>?
  capacityReservationSpecification,

  /// The CPU options for the instance. See CPU Options below for more details.
  final pulumi.Input<LaunchTemplateCpuOptions?>? cpuOptions,

  /// Customize the credit specification of the instance. See Credit
  /// Specification below for more details.
  final pulumi.Input<LaunchTemplateCreditSpecification?>? creditSpecification,

  /// Default Version of the launch template.
  final pulumi.Input<int?>? defaultVersion,

  /// Description of the launch template version (`VersionDescription` in the [EC2 API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateLaunchTemplateVersion.html)). Launch templates in AWS do not have a template-level description; whenever a change to this resource creates a new version, the new version is created with this description. To give each version a distinct description, update this argument in the same apply as the other changes.
  final pulumi.Input<String?>? description,

  /// If true, enables [EC2 Instance Stop Protection](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-stop-protection.html).
  final pulumi.Input<bool?>? disableApiStop,

  /// If `true`, enables [EC2 Instance
  /// Termination Protection](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_ChangingDisableAPITermination.html)
  final pulumi.Input<bool?>? disableApiTermination,

  /// If `true`, the launched EC2 instance will be EBS-optimized.
  final pulumi.Input<String?>? ebsOptimized,

  /// Enable Nitro Enclaves on launched instances. See Enclave Options below for more details.
  final pulumi.Input<LaunchTemplateEnclaveOptions?>? enclaveOptions,

  /// The hibernation options for the instance. See Hibernation Options below for more details.
  final pulumi.Input<LaunchTemplateHibernationOptions?>? hibernationOptions,

  /// The IAM Instance Profile to launch the instance with. See Instance Profile
  /// below for more details.
  final pulumi.Input<LaunchTemplateIamInstanceProfile?>? iamInstanceProfile,

  /// The AMI from which to launch the instance or use a Systems Manager parameter convention e.g. `resolve:ssm:parameter-name`. See [docs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/create-launch-template.html#use-an-ssm-parameter-instead-of-an-ami-id) for more details.
  final pulumi.Input<String?>? imageId,

  /// Shutdown behavior for the instance. Can be `stop` or `terminate`.
  /// (Default: `stop`).
  final pulumi.Input<String?>? instanceInitiatedShutdownBehavior,

  /// The market (purchasing) option for the instance. See Market Options
  /// below for details.
  final pulumi.Input<LaunchTemplateInstanceMarketOptions?>?
  instanceMarketOptions,

  /// The attribute requirements for the type of instance. If present then `instanceType` cannot be present.
  final pulumi.Input<LaunchTemplateInstanceRequirements?>? instanceRequirements,

  /// The type of the instance. If present then `instanceRequirements` cannot be present.
  final pulumi.Input<String?>? instanceType,

  /// The kernel ID.
  final pulumi.Input<String?>? kernelId,

  /// The key name to use for the instance.
  final pulumi.Input<String?>? keyName,

  /// The latest version of the launch template.
  final pulumi.Input<int?>? latestVersion,

  /// A list of license specifications to associate with. See License Specification below for more details.
  final pulumi.Input<List<LaunchTemplateLicenseSpecification>?>?
  licenseSpecifications,

  /// The maintenance options for the instance. See Maintenance Options below for more details.
  final pulumi.Input<LaunchTemplateMaintenanceOptions?>? maintenanceOptions,

  /// Customize the metadata options for the instance. See Metadata Options below for more details.
  final pulumi.Input<LaunchTemplateMetadataOptions?>? metadataOptions,

  /// The monitoring option for the instance. See Monitoring below for more details.
  final pulumi.Input<LaunchTemplateMonitoring?>? monitoring,

  /// The name of the launch template. If you leave this blank, the provider will auto-generate a unique name.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// Customize network interfaces to be attached at instance boot time. See Network
  /// Interfaces below for more details.
  final pulumi.Input<List<LaunchTemplateNetworkInterface>?>? networkInterfaces,
  final pulumi.Input<LaunchTemplateNetworkPerformanceOptions?>?
  networkPerformanceOptions,

  /// The placement of the instance. See Placement below for more details.
  final pulumi.Input<LaunchTemplatePlacement?>? placement,

  /// The options for the instance hostname. The default values are inherited from the subnet. See Private DNS Name Options below for more details.
  final pulumi.Input<LaunchTemplatePrivateDnsNameOptions?>?
  privateDnsNameOptions,

  /// The ID of the RAM disk.
  final pulumi.Input<String?>? ramDiskId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Secondary interfaces to associate with instances launched from the template. See Secondary
  /// Interfaces below for more details.
  final pulumi.Input<List<LaunchTemplateSecondaryInterface>?>?
  secondaryInterfaces,

  /// A list of security group names to associate with. If you are creating Instances in a VPC, use
  /// `vpcSecurityGroupIds` instead.
  final pulumi.Input<List<String>?>? securityGroupNames,

  /// The tags to apply to the resources during launch. See Tag Specifications below for more details. Default tags are currently not propagated to ASG created resources so you may wish to inject your default tags into this variable against the relevant child resource types created.
  final pulumi.Input<List<LaunchTemplateTagSpecification>?>? tagSpecifications,

  /// A map of tags to assign to the launch template. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Whether to update Default Version each update. Conflicts with `defaultVersion`.
  final pulumi.Input<bool?>? updateDefaultVersion,

  /// The base64-encoded user data to provide when launching the instance.
  final pulumi.Input<String?>? userData,

  /// A list of security group IDs to associate with. Conflicts with `network_interfaces.security_groups`
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'blockDeviceMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<LaunchTemplateBlockDeviceMapping>,
            List<Map<String, dynamic>>
          >(
            blockDeviceMappings,
            (value) =>
                pulumi.Input.encodeList<
                  LaunchTemplateBlockDeviceMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'capacityReservationSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateCapacityReservationSpecification,
            Map<String, dynamic>
          >(capacityReservationSpecification, (value) => value.toMap()),
      'cpuOptions':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateCpuOptions,
            Map<String, dynamic>
          >(cpuOptions, (value) => value.toMap()),
      'creditSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateCreditSpecification,
            Map<String, dynamic>
          >(creditSpecification, (value) => value.toMap()),
      'defaultVersion': ?defaultVersion,
      'description': ?description,
      'disableApiStop': ?disableApiStop,
      'disableApiTermination': ?disableApiTermination,
      'ebsOptimized': ?ebsOptimized,
      'enclaveOptions':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateEnclaveOptions,
            Map<String, dynamic>
          >(enclaveOptions, (value) => value.toMap()),
      'hibernationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateHibernationOptions,
            Map<String, dynamic>
          >(hibernationOptions, (value) => value.toMap()),
      'iamInstanceProfile':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateIamInstanceProfile,
            Map<String, dynamic>
          >(iamInstanceProfile, (value) => value.toMap()),
      'imageId': ?imageId,
      'instanceInitiatedShutdownBehavior': ?instanceInitiatedShutdownBehavior,
      'instanceMarketOptions':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateInstanceMarketOptions,
            Map<String, dynamic>
          >(instanceMarketOptions, (value) => value.toMap()),
      'instanceRequirements':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateInstanceRequirements,
            Map<String, dynamic>
          >(instanceRequirements, (value) => value.toMap()),
      'instanceType': ?instanceType,
      'kernelId': ?kernelId,
      'keyName': ?keyName,
      'latestVersion': ?latestVersion,
      'licenseSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<LaunchTemplateLicenseSpecification>,
            List<Map<String, dynamic>>
          >(
            licenseSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  LaunchTemplateLicenseSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenanceOptions':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateMaintenanceOptions,
            Map<String, dynamic>
          >(maintenanceOptions, (value) => value.toMap()),
      'metadataOptions':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateMetadataOptions,
            Map<String, dynamic>
          >(metadataOptions, (value) => value.toMap()),
      'monitoring':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateMonitoring,
            Map<String, dynamic>
          >(monitoring, (value) => value.toMap()),
      'name': ?name,
      'namePrefix': ?namePrefix,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<LaunchTemplateNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  LaunchTemplateNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkPerformanceOptions':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplateNetworkPerformanceOptions,
            Map<String, dynamic>
          >(networkPerformanceOptions, (value) => value.toMap()),
      'placement':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplatePlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'privateDnsNameOptions':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchTemplatePrivateDnsNameOptions,
            Map<String, dynamic>
          >(privateDnsNameOptions, (value) => value.toMap()),
      'ramDiskId': ?ramDiskId,
      'region': ?region,
      'secondaryInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<LaunchTemplateSecondaryInterface>,
            List<Map<String, dynamic>>
          >(
            secondaryInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  LaunchTemplateSecondaryInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityGroupNames': ?securityGroupNames,
      'tagSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<LaunchTemplateTagSpecification>,
            List<Map<String, dynamic>>
          >(
            tagSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  LaunchTemplateTagSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'updateDefaultVersion': ?updateDefaultVersion,
      'userData': ?userData,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      blockDeviceMappings: pulumi.decodeOptionalInput(
        map['blockDeviceMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          LaunchTemplateBlockDeviceMapping.fromMap,
        ),
      ),
      capacityReservationSpecification: pulumi.decodeOptionalObjectInput(
        map['capacityReservationSpecification'],
        LaunchTemplateCapacityReservationSpecification.fromMap,
      ),
      cpuOptions: pulumi.decodeOptionalObjectInput(
        map['cpuOptions'],
        LaunchTemplateCpuOptions.fromMap,
      ),
      creditSpecification: pulumi.decodeOptionalObjectInput(
        map['creditSpecification'],
        LaunchTemplateCreditSpecification.fromMap,
      ),
      defaultVersion: pulumi.decodeOptionalInput(
        map['defaultVersion'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableApiStop: pulumi.decodeOptionalInput(
        map['disableApiStop'],
        pulumi.decodeBool,
      ),
      disableApiTermination: pulumi.decodeOptionalInput(
        map['disableApiTermination'],
        pulumi.decodeBool,
      ),
      ebsOptimized: pulumi.decodeOptionalInput(
        map['ebsOptimized'],
        pulumi.decodeString,
      ),
      enclaveOptions: pulumi.decodeOptionalObjectInput(
        map['enclaveOptions'],
        LaunchTemplateEnclaveOptions.fromMap,
      ),
      hibernationOptions: pulumi.decodeOptionalObjectInput(
        map['hibernationOptions'],
        LaunchTemplateHibernationOptions.fromMap,
      ),
      iamInstanceProfile: pulumi.decodeOptionalObjectInput(
        map['iamInstanceProfile'],
        LaunchTemplateIamInstanceProfile.fromMap,
      ),
      imageId: pulumi.decodeOptionalInput(map['imageId'], pulumi.decodeString),
      instanceInitiatedShutdownBehavior: pulumi.decodeOptionalInput(
        map['instanceInitiatedShutdownBehavior'],
        pulumi.decodeString,
      ),
      instanceMarketOptions: pulumi.decodeOptionalObjectInput(
        map['instanceMarketOptions'],
        LaunchTemplateInstanceMarketOptions.fromMap,
      ),
      instanceRequirements: pulumi.decodeOptionalObjectInput(
        map['instanceRequirements'],
        LaunchTemplateInstanceRequirements.fromMap,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      kernelId: pulumi.decodeOptionalInput(
        map['kernelId'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      latestVersion: pulumi.decodeOptionalInput(
        map['latestVersion'],
        pulumi.decodeInt,
      ),
      licenseSpecifications: pulumi.decodeOptionalInput(
        map['licenseSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          LaunchTemplateLicenseSpecification.fromMap,
        ),
      ),
      maintenanceOptions: pulumi.decodeOptionalObjectInput(
        map['maintenanceOptions'],
        LaunchTemplateMaintenanceOptions.fromMap,
      ),
      metadataOptions: pulumi.decodeOptionalObjectInput(
        map['metadataOptions'],
        LaunchTemplateMetadataOptions.fromMap,
      ),
      monitoring: pulumi.decodeOptionalObjectInput(
        map['monitoring'],
        LaunchTemplateMonitoring.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          LaunchTemplateNetworkInterface.fromMap,
        ),
      ),
      networkPerformanceOptions: pulumi.decodeOptionalObjectInput(
        map['networkPerformanceOptions'],
        LaunchTemplateNetworkPerformanceOptions.fromMap,
      ),
      placement: pulumi.decodeOptionalObjectInput(
        map['placement'],
        LaunchTemplatePlacement.fromMap,
      ),
      privateDnsNameOptions: pulumi.decodeOptionalObjectInput(
        map['privateDnsNameOptions'],
        LaunchTemplatePrivateDnsNameOptions.fromMap,
      ),
      ramDiskId: pulumi.decodeOptionalInput(
        map['ramDiskId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secondaryInterfaces: pulumi.decodeOptionalInput(
        map['secondaryInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          LaunchTemplateSecondaryInterface.fromMap,
        ),
      ),
      securityGroupNames: pulumi.decodeOptionalInput(
        map['securityGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagSpecifications: pulumi.decodeOptionalInput(
        map['tagSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          LaunchTemplateTagSpecification.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateDefaultVersion: pulumi.decodeOptionalInput(
        map['updateDefaultVersion'],
        pulumi.decodeBool,
      ),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
