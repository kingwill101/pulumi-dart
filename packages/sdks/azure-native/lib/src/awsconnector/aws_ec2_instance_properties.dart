// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'architecture_values_enum_value.dart';
import 'boot_mode_values_enum_value.dart';
import 'capacity_reservation_specification_response.dart';
import 'cpu_options.dart';
import 'device_type_enum_value.dart';
import 'elastic_gpu_association.dart';
import 'elastic_inference_accelerator_association.dart';
import 'enclave_options.dart';
import 'group_identifier.dart';
import 'hibernation_options.dart';
import 'hypervisor_type_enum_value.dart';
import 'iam_instance_profile.dart';
import 'instance_block_device_mapping.dart';
import 'instance_boot_mode_values_enum_value.dart';
import 'instance_lifecycle_type_enum_value.dart';
import 'instance_maintenance_options.dart';
import 'instance_metadata_options_response.dart';
import 'instance_network_interface.dart';
import 'instance_state.dart';
import 'instance_type_enum_value.dart';
import 'license_configuration.dart';
import 'monitoring.dart';
import 'placement.dart';
import 'platform_values_enum_value.dart';
import 'private_dns_name_options_response.dart';
import 'product_code.dart';
import 'state_reason.dart';
import 'tag.dart';
import 'virtualization_type_enum_value.dart';

/// Definition of awsEc2Instance
class const AwsEc2InstanceProperties({
  /// &lt;p&gt;The AMI launch index, which can be used to find this instance in the launch group.&lt;/p&gt;
  final pulumi.Input<int?>? amiLaunchIndex,

  /// &lt;p&gt;The architecture of the image.&lt;/p&gt;
  final pulumi.Input<ArchitectureValuesEnumValue?>? architecture,

  /// &lt;p&gt;Any block device mapping entries for the instance.&lt;/p&gt;
  final pulumi.Input<List<InstanceBlockDeviceMapping>?>? blockDeviceMappings,

  /// &lt;p&gt;The boot mode that was specified by the AMI. If the value is &lt;code&gt;uefi-preferred&lt;/code&gt;, the AMI supports both UEFI and Legacy BIOS. The &lt;code&gt;currentInstanceBootMode&lt;/code&gt; parameter is the boot mode that is used to boot the instance at launch or start.&lt;/p&gt; &lt;note&gt; &lt;p&gt;The operating system contained in the AMI must be configured to support the specified boot mode.&lt;/p&gt; &lt;/note&gt; &lt;p&gt;For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-boot.html'&gt;Boot modes&lt;/a&gt; in the &lt;i&gt;Amazon EC2 User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<BootModeValuesEnumValue?>? bootMode,

  /// &lt;p&gt;The ID of the Capacity Reservation.&lt;/p&gt;
  final pulumi.Input<String?>? capacityReservationId,

  /// &lt;p&gt;Information about the Capacity Reservation targeting option.&lt;/p&gt;
  final pulumi.Input<CapacityReservationSpecificationResponse?>?
  capacityReservationSpecification,

  /// &lt;p&gt;The idempotency token you provided when you launched the instance, if applicable.&lt;/p&gt;
  final pulumi.Input<String?>? clientToken,

  /// &lt;p&gt;The CPU options for the instance.&lt;/p&gt;
  final pulumi.Input<CpuOptions?>? cpuOptions,

  /// &lt;p&gt;The boot mode that is used to boot the instance at launch or start. For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-boot.html'&gt;Boot modes&lt;/a&gt; in the &lt;i&gt;Amazon EC2 User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<InstanceBootModeValuesEnumValue?>? currentInstanceBootMode,

  /// &lt;p&gt;Indicates whether the instance is optimized for Amazon EBS I/O. This optimization provides dedicated throughput to Amazon EBS and an optimized configuration stack to provide optimal I/O performance. This optimization isn't available with all instance types. Additional usage charges apply when using an EBS Optimized instance.&lt;/p&gt;
  final pulumi.Input<bool?>? ebsOptimized,

  /// &lt;p&gt;Deprecated.&lt;/p&gt; &lt;note&gt; &lt;p&gt;Amazon Elastic Graphics reached end of life on January 8, 2024. For workloads that require graphics acceleration, we recommend that you use Amazon EC2 G4ad, G4dn, or G5 instances.&lt;/p&gt; &lt;/note&gt;
  final pulumi.Input<List<ElasticGpuAssociation>?>? elasticGpuAssociations,

  /// &lt;p&gt;The elastic inference accelerator associated with the instance.&lt;/p&gt;
  final pulumi.Input<List<ElasticInferenceAcceleratorAssociation>?>?
  elasticInferenceAcceleratorAssociations,

  /// &lt;p&gt;Specifies whether enhanced networking with ENA is enabled.&lt;/p&gt;
  final pulumi.Input<bool?>? enaSupport,

  /// &lt;p&gt;Indicates whether the instance is enabled for Amazon Web Services Nitro Enclaves.&lt;/p&gt;
  final pulumi.Input<EnclaveOptions?>? enclaveOptions,

  /// &lt;p&gt;Indicates whether the instance is enabled for hibernation.&lt;/p&gt;
  final pulumi.Input<HibernationOptions?>? hibernationOptions,

  /// &lt;p&gt;The hypervisor type of the instance. The value &lt;code&gt;xen&lt;/code&gt; is used for both Xen and Nitro hypervisors.&lt;/p&gt;
  final pulumi.Input<HypervisorTypeEnumValue?>? hypervisor,

  /// &lt;p&gt;The IAM instance profile associated with the instance, if applicable.&lt;/p&gt;
  final pulumi.Input<IamInstanceProfile?>? iamInstanceProfile,

  /// &lt;p&gt;The ID of the AMI used to launch the instance.&lt;/p&gt;
  final pulumi.Input<String?>? imageId,

  /// &lt;p&gt;The ID of the instance.&lt;/p&gt;
  final pulumi.Input<String?>? instanceId,

  /// &lt;p&gt;Indicates whether this is a Spot Instance or a Scheduled Instance.&lt;/p&gt;
  final pulumi.Input<InstanceLifecycleTypeEnumValue?>? instanceLifecycle,

  /// &lt;p&gt;The instance type.&lt;/p&gt;
  final pulumi.Input<InstanceTypeEnumValue?>? instanceType,

  /// &lt;p&gt;The IPv6 address assigned to the instance.&lt;/p&gt;
  final pulumi.Input<String?>? ipv6Address,

  /// &lt;p&gt;The kernel associated with this instance, if applicable.&lt;/p&gt;
  final pulumi.Input<String?>? kernelId,

  /// &lt;p&gt;The name of the key pair, if this instance was launched with an associated key pair.&lt;/p&gt;
  final pulumi.Input<String?>? keyName,

  /// &lt;p&gt;The time the instance was launched.&lt;/p&gt;
  final pulumi.Input<String?>? launchTime,

  /// &lt;p&gt;The license configurations for the instance.&lt;/p&gt;
  final pulumi.Input<List<LicenseConfiguration>?>? licenses,

  /// &lt;p&gt;Provides information on the recovery and maintenance options of your instance.&lt;/p&gt;
  final pulumi.Input<InstanceMaintenanceOptions?>? maintenanceOptions,

  /// &lt;p&gt;The metadata options for the instance.&lt;/p&gt;
  final pulumi.Input<InstanceMetadataOptionsResponse?>? metadataOptions,

  /// &lt;p&gt;The monitoring for the instance.&lt;/p&gt;
  final pulumi.Input<Monitoring?>? monitoring,

  /// &lt;p&gt;The network interfaces for the instance.&lt;/p&gt;
  final pulumi.Input<List<InstanceNetworkInterface>?>? networkInterfaces,

  /// &lt;p&gt;The Amazon Resource Name (ARN) of the Outpost.&lt;/p&gt;
  final pulumi.Input<String?>? outpostArn,

  /// &lt;p&gt;The location where the instance launched, if applicable.&lt;/p&gt;
  final pulumi.Input<Placement?>? placement,

  /// &lt;p&gt;The platform. This value is &lt;code&gt;windows&lt;/code&gt; for Windows instances; otherwise, it is empty.&lt;/p&gt;
  final pulumi.Input<PlatformValuesEnumValue?>? platform,

  /// &lt;p&gt;The platform details value for the instance. For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/billing-info-fields.html'&gt;AMI billing information fields&lt;/a&gt; in the &lt;i&gt;Amazon EC2 User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? platformDetails,

  /// &lt;p&gt;[IPv4 only] The private DNS hostname name assigned to the instance. This DNS hostname can only be used inside the Amazon EC2 network. This name is not available until the instance enters the &lt;code&gt;running&lt;/code&gt; state. &lt;/p&gt; &lt;p&gt;The Amazon-provided DNS server resolves Amazon-provided private DNS hostnames if you've enabled DNS resolution and DNS hostnames in your VPC. If you are not using the Amazon-provided DNS server in your VPC, your custom domain name servers must resolve the hostname as appropriate.&lt;/p&gt;
  final pulumi.Input<String?>? privateDnsName,

  /// &lt;p&gt;The options for the instance hostname.&lt;/p&gt;
  final pulumi.Input<PrivateDnsNameOptionsResponse?>? privateDnsNameOptions,

  /// &lt;p&gt;The private IPv4 address assigned to the instance.&lt;/p&gt;
  final pulumi.Input<String?>? privateIpAddress,

  /// &lt;p&gt;The product codes attached to this instance, if applicable.&lt;/p&gt;
  final pulumi.Input<List<ProductCode>?>? productCodes,

  /// &lt;p&gt;[IPv4 only] The public DNS name assigned to the instance. This name is not available until the instance enters the &lt;code&gt;running&lt;/code&gt; state. This name is only available if you've enabled DNS hostnames for your VPC.&lt;/p&gt;
  final pulumi.Input<String?>? publicDnsName,

  /// &lt;p&gt;The public IPv4 address, or the Carrier IP address assigned to the instance, if applicable.&lt;/p&gt; &lt;p&gt;A Carrier IP address only applies to an instance launched in a subnet associated with a Wavelength Zone.&lt;/p&gt;
  final pulumi.Input<String?>? publicIpAddress,

  /// &lt;p&gt;The RAM disk associated with this instance, if applicable.&lt;/p&gt;
  final pulumi.Input<String?>? ramdiskId,

  /// &lt;p&gt;The device name of the root device volume (for example, &lt;code&gt;/dev/sda1&lt;/code&gt;).&lt;/p&gt;
  final pulumi.Input<String?>? rootDeviceName,

  /// &lt;p&gt;The root device type used by the AMI. The AMI can use an EBS volume or an instance store volume.&lt;/p&gt;
  final pulumi.Input<DeviceTypeEnumValue?>? rootDeviceType,

  /// &lt;p&gt;The security groups for the instance.&lt;/p&gt;
  final pulumi.Input<List<GroupIdentifier>?>? securityGroups,

  /// &lt;p&gt;Indicates whether source/destination checking is enabled.&lt;/p&gt;
  final pulumi.Input<bool?>? sourceDestCheck,

  /// &lt;p&gt;If the request is a Spot Instance request, the ID of the request.&lt;/p&gt;
  final pulumi.Input<String?>? spotInstanceRequestId,

  /// &lt;p&gt;Specifies whether enhanced networking with the Intel 82599 Virtual Function interface is enabled.&lt;/p&gt;
  final pulumi.Input<String?>? sriovNetSupport,

  /// &lt;p&gt;The current state of the instance.&lt;/p&gt;
  final pulumi.Input<InstanceState?>? state,

  /// &lt;p&gt;The reason for the most recent state transition.&lt;/p&gt;
  final pulumi.Input<StateReason?>? stateReason,

  /// &lt;p&gt;The reason for the most recent state transition. This might be an empty string.&lt;/p&gt;
  final pulumi.Input<String?>? stateTransitionReason,

  /// &lt;p&gt;The ID of the subnet in which the instance is running.&lt;/p&gt;
  final pulumi.Input<String?>? subnetId,

  /// &lt;p&gt;Any tags assigned to the instance.&lt;/p&gt;
  final pulumi.Input<List<Tag>?>? tags,

  /// &lt;p&gt;If the instance is configured for NitroTPM support, the value is &lt;code&gt;v2.0&lt;/code&gt;. For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitrotpm.html'&gt;NitroTPM&lt;/a&gt; in the &lt;i&gt;Amazon EC2 User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? tpmSupport,

  /// &lt;p&gt;The usage operation value for the instance. For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/billing-info-fields.html'&gt;AMI billing information fields&lt;/a&gt; in the &lt;i&gt;Amazon EC2 User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? usageOperation,

  /// &lt;p&gt;The time that the usage operation was last updated.&lt;/p&gt;
  final pulumi.Input<String?>? usageOperationUpdateTime,

  /// &lt;p&gt;The virtualization type of the instance.&lt;/p&gt;
  final pulumi.Input<VirtualizationTypeEnumValue?>? virtualizationType,

  /// &lt;p&gt;The ID of the VPC in which the instance is running.&lt;/p&gt;
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amiLaunchIndex': ?amiLaunchIndex,
      'architecture':
          ?pulumi.Input.mapOptionalInputValue<
            ArchitectureValuesEnumValue,
            Map<String, dynamic>
          >(architecture, (value) => value.toMap()),
      'blockDeviceMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceBlockDeviceMapping>,
            List<Map<String, dynamic>>
          >(
            blockDeviceMappings,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceBlockDeviceMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bootMode':
          ?pulumi.Input.mapOptionalInputValue<
            BootModeValuesEnumValue,
            Map<String, dynamic>
          >(bootMode, (value) => value.toMap()),
      'capacityReservationId': ?capacityReservationId,
      'capacityReservationSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityReservationSpecificationResponse,
            Map<String, dynamic>
          >(capacityReservationSpecification, (value) => value.toMap()),
      'clientToken': ?clientToken,
      'cpuOptions':
          ?pulumi.Input.mapOptionalInputValue<CpuOptions, Map<String, dynamic>>(
            cpuOptions,
            (value) => value.toMap(),
          ),
      'currentInstanceBootMode':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceBootModeValuesEnumValue,
            Map<String, dynamic>
          >(currentInstanceBootMode, (value) => value.toMap()),
      'ebsOptimized': ?ebsOptimized,
      'elasticGpuAssociations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ElasticGpuAssociation>,
            List<Map<String, dynamic>>
          >(
            elasticGpuAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  ElasticGpuAssociation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'elasticInferenceAcceleratorAssociations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ElasticInferenceAcceleratorAssociation>,
            List<Map<String, dynamic>>
          >(
            elasticInferenceAcceleratorAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  ElasticInferenceAcceleratorAssociation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enaSupport': ?enaSupport,
      'enclaveOptions':
          ?pulumi.Input.mapOptionalInputValue<
            EnclaveOptions,
            Map<String, dynamic>
          >(enclaveOptions, (value) => value.toMap()),
      'hibernationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            HibernationOptions,
            Map<String, dynamic>
          >(hibernationOptions, (value) => value.toMap()),
      'hypervisor':
          ?pulumi.Input.mapOptionalInputValue<
            HypervisorTypeEnumValue,
            Map<String, dynamic>
          >(hypervisor, (value) => value.toMap()),
      'iamInstanceProfile':
          ?pulumi.Input.mapOptionalInputValue<
            IamInstanceProfile,
            Map<String, dynamic>
          >(iamInstanceProfile, (value) => value.toMap()),
      'imageId': ?imageId,
      'instanceId': ?instanceId,
      'instanceLifecycle':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceLifecycleTypeEnumValue,
            Map<String, dynamic>
          >(instanceLifecycle, (value) => value.toMap()),
      'instanceType':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceTypeEnumValue,
            Map<String, dynamic>
          >(instanceType, (value) => value.toMap()),
      'ipv6Address': ?ipv6Address,
      'kernelId': ?kernelId,
      'keyName': ?keyName,
      'launchTime': ?launchTime,
      'licenses':
          ?pulumi.Input.mapOptionalInputValue<
            List<LicenseConfiguration>,
            List<Map<String, dynamic>>
          >(
            licenses,
            (value) =>
                pulumi.Input.encodeList<
                  LicenseConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenanceOptions':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMaintenanceOptions,
            Map<String, dynamic>
          >(maintenanceOptions, (value) => value.toMap()),
      'metadataOptions':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMetadataOptionsResponse,
            Map<String, dynamic>
          >(metadataOptions, (value) => value.toMap()),
      'monitoring':
          ?pulumi.Input.mapOptionalInputValue<Monitoring, Map<String, dynamic>>(
            monitoring,
            (value) => value.toMap(),
          ),
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outpostArn': ?outpostArn,
      'placement':
          ?pulumi.Input.mapOptionalInputValue<Placement, Map<String, dynamic>>(
            placement,
            (value) => value.toMap(),
          ),
      'platform':
          ?pulumi.Input.mapOptionalInputValue<
            PlatformValuesEnumValue,
            Map<String, dynamic>
          >(platform, (value) => value.toMap()),
      'platformDetails': ?platformDetails,
      'privateDnsName': ?privateDnsName,
      'privateDnsNameOptions':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateDnsNameOptionsResponse,
            Map<String, dynamic>
          >(privateDnsNameOptions, (value) => value.toMap()),
      'privateIpAddress': ?privateIpAddress,
      'productCodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProductCode>,
            List<Map<String, dynamic>>
          >(
            productCodes,
            (value) =>
                pulumi.Input.encodeList<ProductCode, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'publicDnsName': ?publicDnsName,
      'publicIpAddress': ?publicIpAddress,
      'ramdiskId': ?ramdiskId,
      'rootDeviceName': ?rootDeviceName,
      'rootDeviceType':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceTypeEnumValue,
            Map<String, dynamic>
          >(rootDeviceType, (value) => value.toMap()),
      'securityGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupIdentifier>,
            List<Map<String, dynamic>>
          >(
            securityGroups,
            (value) =>
                pulumi.Input.encodeList<GroupIdentifier, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sourceDestCheck': ?sourceDestCheck,
      'spotInstanceRequestId': ?spotInstanceRequestId,
      'sriovNetSupport': ?sriovNetSupport,
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceState,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
      'stateReason':
          ?pulumi.Input.mapOptionalInputValue<
            StateReason,
            Map<String, dynamic>
          >(stateReason, (value) => value.toMap()),
      'stateTransitionReason': ?stateTransitionReason,
      'subnetId': ?subnetId,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<Tag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) => pulumi.Input.encodeList<Tag, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'tpmSupport': ?tpmSupport,
      'usageOperation': ?usageOperation,
      'usageOperationUpdateTime': ?usageOperationUpdateTime,
      'virtualizationType':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualizationTypeEnumValue,
            Map<String, dynamic>
          >(virtualizationType, (value) => value.toMap()),
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amiLaunchIndex: pulumi.decodeOptionalInput(
        map['amiLaunchIndex'],
        pulumi.decodeInt,
      ),
      architecture: pulumi.decodeOptionalObjectInput(
        map['architecture'],
        ArchitectureValuesEnumValue.fromMap,
      ),
      blockDeviceMappings: pulumi.decodeOptionalInput(
        map['blockDeviceMappings'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceBlockDeviceMapping.fromMap),
      ),
      bootMode: pulumi.decodeOptionalObjectInput(
        map['bootMode'],
        BootModeValuesEnumValue.fromMap,
      ),
      capacityReservationId: pulumi.decodeOptionalInput(
        map['capacityReservationId'],
        pulumi.decodeString,
      ),
      capacityReservationSpecification: pulumi.decodeOptionalObjectInput(
        map['capacityReservationSpecification'],
        CapacityReservationSpecificationResponse.fromMap,
      ),
      clientToken: pulumi.decodeOptionalInput(
        map['clientToken'],
        pulumi.decodeString,
      ),
      cpuOptions: pulumi.decodeOptionalObjectInput(
        map['cpuOptions'],
        CpuOptions.fromMap,
      ),
      currentInstanceBootMode: pulumi.decodeOptionalObjectInput(
        map['currentInstanceBootMode'],
        InstanceBootModeValuesEnumValue.fromMap,
      ),
      ebsOptimized: pulumi.decodeOptionalInput(
        map['ebsOptimized'],
        pulumi.decodeBool,
      ),
      elasticGpuAssociations: pulumi.decodeOptionalInput(
        map['elasticGpuAssociations'],
        (value) =>
            pulumi.decodeObjectList(value, ElasticGpuAssociation.fromMap),
      ),
      elasticInferenceAcceleratorAssociations: pulumi.decodeOptionalInput(
        map['elasticInferenceAcceleratorAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          ElasticInferenceAcceleratorAssociation.fromMap,
        ),
      ),
      enaSupport: pulumi.decodeOptionalInput(
        map['enaSupport'],
        pulumi.decodeBool,
      ),
      enclaveOptions: pulumi.decodeOptionalObjectInput(
        map['enclaveOptions'],
        EnclaveOptions.fromMap,
      ),
      hibernationOptions: pulumi.decodeOptionalObjectInput(
        map['hibernationOptions'],
        HibernationOptions.fromMap,
      ),
      hypervisor: pulumi.decodeOptionalObjectInput(
        map['hypervisor'],
        HypervisorTypeEnumValue.fromMap,
      ),
      iamInstanceProfile: pulumi.decodeOptionalObjectInput(
        map['iamInstanceProfile'],
        IamInstanceProfile.fromMap,
      ),
      imageId: pulumi.decodeOptionalInput(map['imageId'], pulumi.decodeString),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      instanceLifecycle: pulumi.decodeOptionalObjectInput(
        map['instanceLifecycle'],
        InstanceLifecycleTypeEnumValue.fromMap,
      ),
      instanceType: pulumi.decodeOptionalObjectInput(
        map['instanceType'],
        InstanceTypeEnumValue.fromMap,
      ),
      ipv6Address: pulumi.decodeOptionalInput(
        map['ipv6Address'],
        pulumi.decodeString,
      ),
      kernelId: pulumi.decodeOptionalInput(
        map['kernelId'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      launchTime: pulumi.decodeOptionalInput(
        map['launchTime'],
        pulumi.decodeString,
      ),
      licenses: pulumi.decodeOptionalInput(
        map['licenses'],
        (value) => pulumi.decodeObjectList(value, LicenseConfiguration.fromMap),
      ),
      maintenanceOptions: pulumi.decodeOptionalObjectInput(
        map['maintenanceOptions'],
        InstanceMaintenanceOptions.fromMap,
      ),
      metadataOptions: pulumi.decodeOptionalObjectInput(
        map['metadataOptions'],
        InstanceMetadataOptionsResponse.fromMap,
      ),
      monitoring: pulumi.decodeOptionalObjectInput(
        map['monitoring'],
        Monitoring.fromMap,
      ),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceNetworkInterface.fromMap),
      ),
      outpostArn: pulumi.decodeOptionalInput(
        map['outpostArn'],
        pulumi.decodeString,
      ),
      placement: pulumi.decodeOptionalObjectInput(
        map['placement'],
        Placement.fromMap,
      ),
      platform: pulumi.decodeOptionalObjectInput(
        map['platform'],
        PlatformValuesEnumValue.fromMap,
      ),
      platformDetails: pulumi.decodeOptionalInput(
        map['platformDetails'],
        pulumi.decodeString,
      ),
      privateDnsName: pulumi.decodeOptionalInput(
        map['privateDnsName'],
        pulumi.decodeString,
      ),
      privateDnsNameOptions: pulumi.decodeOptionalObjectInput(
        map['privateDnsNameOptions'],
        PrivateDnsNameOptionsResponse.fromMap,
      ),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      productCodes: pulumi.decodeOptionalInput(
        map['productCodes'],
        (value) => pulumi.decodeObjectList(value, ProductCode.fromMap),
      ),
      publicDnsName: pulumi.decodeOptionalInput(
        map['publicDnsName'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeOptionalInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
      ramdiskId: pulumi.decodeOptionalInput(
        map['ramdiskId'],
        pulumi.decodeString,
      ),
      rootDeviceName: pulumi.decodeOptionalInput(
        map['rootDeviceName'],
        pulumi.decodeString,
      ),
      rootDeviceType: pulumi.decodeOptionalObjectInput(
        map['rootDeviceType'],
        DeviceTypeEnumValue.fromMap,
      ),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) => pulumi.decodeObjectList(value, GroupIdentifier.fromMap),
      ),
      sourceDestCheck: pulumi.decodeOptionalInput(
        map['sourceDestCheck'],
        pulumi.decodeBool,
      ),
      spotInstanceRequestId: pulumi.decodeOptionalInput(
        map['spotInstanceRequestId'],
        pulumi.decodeString,
      ),
      sriovNetSupport: pulumi.decodeOptionalInput(
        map['sriovNetSupport'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalObjectInput(
        map['state'],
        InstanceState.fromMap,
      ),
      stateReason: pulumi.decodeOptionalObjectInput(
        map['stateReason'],
        StateReason.fromMap,
      ),
      stateTransitionReason: pulumi.decodeOptionalInput(
        map['stateTransitionReason'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, Tag.fromMap),
      ),
      tpmSupport: pulumi.decodeOptionalInput(
        map['tpmSupport'],
        pulumi.decodeString,
      ),
      usageOperation: pulumi.decodeOptionalInput(
        map['usageOperation'],
        pulumi.decodeString,
      ),
      usageOperationUpdateTime: pulumi.decodeOptionalInput(
        map['usageOperationUpdateTime'],
        pulumi.decodeString,
      ),
      virtualizationType: pulumi.decodeOptionalObjectInput(
        map['virtualizationType'],
        VirtualizationTypeEnumValue.fromMap,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
