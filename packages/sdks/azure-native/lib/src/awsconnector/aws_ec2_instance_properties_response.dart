// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'architecture_values_enum_value_response.dart';
import 'boot_mode_values_enum_value_response.dart';
import 'capacity_reservation_specification_response_response.dart';
import 'cpu_options_response.dart';
import 'device_type_enum_value_response.dart';
import 'elastic_gpu_association_response.dart';
import 'elastic_inference_accelerator_association_response.dart';
import 'enclave_options_response.dart';
import 'group_identifier_response.dart';
import 'hibernation_options_response.dart';
import 'hypervisor_type_enum_value_response.dart';
import 'iam_instance_profile_response.dart';
import 'instance_block_device_mapping_response.dart';
import 'instance_boot_mode_values_enum_value_response.dart';
import 'instance_lifecycle_type_enum_value_response.dart';
import 'instance_maintenance_options_response.dart';
import 'instance_metadata_options_response_response.dart';
import 'instance_network_interface_response.dart';
import 'instance_state_response.dart';
import 'instance_type_enum_value_response.dart';
import 'license_configuration_response.dart';
import 'monitoring_response.dart';
import 'placement_response.dart';
import 'platform_values_enum_value_response.dart';
import 'private_dns_name_options_response_response.dart';
import 'product_code_response.dart';
import 'state_reason_response.dart';
import 'tag_response.dart';
import 'virtualization_type_enum_value_response.dart';

/// Definition of awsEc2Instance
class const AwsEc2InstancePropertiesResponse({
  /// &lt;p&gt;The AMI launch index, which can be used to find this instance in the launch group.&lt;/p&gt;
  final pulumi.Input<int?>? amiLaunchIndex,

  /// &lt;p&gt;The architecture of the image.&lt;/p&gt;
  final pulumi.Input<ArchitectureValuesEnumValueResponse?>? architecture,

  /// &lt;p&gt;Any block device mapping entries for the instance.&lt;/p&gt;
  final pulumi.Input<List<InstanceBlockDeviceMappingResponse>?>?
  blockDeviceMappings,

  /// &lt;p&gt;The boot mode that was specified by the AMI. If the value is &lt;code&gt;uefi-preferred&lt;/code&gt;, the AMI supports both UEFI and Legacy BIOS. The &lt;code&gt;currentInstanceBootMode&lt;/code&gt; parameter is the boot mode that is used to boot the instance at launch or start.&lt;/p&gt; &lt;note&gt; &lt;p&gt;The operating system contained in the AMI must be configured to support the specified boot mode.&lt;/p&gt; &lt;/note&gt; &lt;p&gt;For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-boot.html'&gt;Boot modes&lt;/a&gt; in the &lt;i&gt;Amazon EC2 User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<BootModeValuesEnumValueResponse?>? bootMode,

  /// &lt;p&gt;The ID of the Capacity Reservation.&lt;/p&gt;
  final pulumi.Input<String?>? capacityReservationId,

  /// &lt;p&gt;Information about the Capacity Reservation targeting option.&lt;/p&gt;
  final pulumi.Input<CapacityReservationSpecificationResponseResponse?>?
  capacityReservationSpecification,

  /// &lt;p&gt;The idempotency token you provided when you launched the instance, if applicable.&lt;/p&gt;
  final pulumi.Input<String?>? clientToken,

  /// &lt;p&gt;The CPU options for the instance.&lt;/p&gt;
  final pulumi.Input<CpuOptionsResponse?>? cpuOptions,

  /// &lt;p&gt;The boot mode that is used to boot the instance at launch or start. For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-boot.html'&gt;Boot modes&lt;/a&gt; in the &lt;i&gt;Amazon EC2 User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<InstanceBootModeValuesEnumValueResponse?>?
  currentInstanceBootMode,

  /// &lt;p&gt;Indicates whether the instance is optimized for Amazon EBS I/O. This optimization provides dedicated throughput to Amazon EBS and an optimized configuration stack to provide optimal I/O performance. This optimization isn't available with all instance types. Additional usage charges apply when using an EBS Optimized instance.&lt;/p&gt;
  final pulumi.Input<bool?>? ebsOptimized,

  /// &lt;p&gt;Deprecated.&lt;/p&gt; &lt;note&gt; &lt;p&gt;Amazon Elastic Graphics reached end of life on January 8, 2024. For workloads that require graphics acceleration, we recommend that you use Amazon EC2 G4ad, G4dn, or G5 instances.&lt;/p&gt; &lt;/note&gt;
  final pulumi.Input<List<ElasticGpuAssociationResponse>?>?
  elasticGpuAssociations,

  /// &lt;p&gt;The elastic inference accelerator associated with the instance.&lt;/p&gt;
  final pulumi.Input<List<ElasticInferenceAcceleratorAssociationResponse>?>?
  elasticInferenceAcceleratorAssociations,

  /// &lt;p&gt;Specifies whether enhanced networking with ENA is enabled.&lt;/p&gt;
  final pulumi.Input<bool?>? enaSupport,

  /// &lt;p&gt;Indicates whether the instance is enabled for Amazon Web Services Nitro Enclaves.&lt;/p&gt;
  final pulumi.Input<EnclaveOptionsResponse?>? enclaveOptions,

  /// &lt;p&gt;Indicates whether the instance is enabled for hibernation.&lt;/p&gt;
  final pulumi.Input<HibernationOptionsResponse?>? hibernationOptions,

  /// &lt;p&gt;The hypervisor type of the instance. The value &lt;code&gt;xen&lt;/code&gt; is used for both Xen and Nitro hypervisors.&lt;/p&gt;
  final pulumi.Input<HypervisorTypeEnumValueResponse?>? hypervisor,

  /// &lt;p&gt;The IAM instance profile associated with the instance, if applicable.&lt;/p&gt;
  final pulumi.Input<IamInstanceProfileResponse?>? iamInstanceProfile,

  /// &lt;p&gt;The ID of the AMI used to launch the instance.&lt;/p&gt;
  final pulumi.Input<String?>? imageId,

  /// &lt;p&gt;The ID of the instance.&lt;/p&gt;
  final pulumi.Input<String?>? instanceId,

  /// &lt;p&gt;Indicates whether this is a Spot Instance or a Scheduled Instance.&lt;/p&gt;
  final pulumi.Input<InstanceLifecycleTypeEnumValueResponse?>?
  instanceLifecycle,

  /// &lt;p&gt;The instance type.&lt;/p&gt;
  final pulumi.Input<InstanceTypeEnumValueResponse?>? instanceType,

  /// &lt;p&gt;The IPv6 address assigned to the instance.&lt;/p&gt;
  final pulumi.Input<String?>? ipv6Address,

  /// &lt;p&gt;The kernel associated with this instance, if applicable.&lt;/p&gt;
  final pulumi.Input<String?>? kernelId,

  /// &lt;p&gt;The name of the key pair, if this instance was launched with an associated key pair.&lt;/p&gt;
  final pulumi.Input<String?>? keyName,

  /// &lt;p&gt;The time the instance was launched.&lt;/p&gt;
  final pulumi.Input<String?>? launchTime,

  /// &lt;p&gt;The license configurations for the instance.&lt;/p&gt;
  final pulumi.Input<List<LicenseConfigurationResponse>?>? licenses,

  /// &lt;p&gt;Provides information on the recovery and maintenance options of your instance.&lt;/p&gt;
  final pulumi.Input<InstanceMaintenanceOptionsResponse?>? maintenanceOptions,

  /// &lt;p&gt;The metadata options for the instance.&lt;/p&gt;
  final pulumi.Input<InstanceMetadataOptionsResponseResponse?>? metadataOptions,

  /// &lt;p&gt;The monitoring for the instance.&lt;/p&gt;
  final pulumi.Input<MonitoringResponse?>? monitoring,

  /// &lt;p&gt;The network interfaces for the instance.&lt;/p&gt;
  final pulumi.Input<List<InstanceNetworkInterfaceResponse>?>?
  networkInterfaces,

  /// &lt;p&gt;The Amazon Resource Name (ARN) of the Outpost.&lt;/p&gt;
  final pulumi.Input<String?>? outpostArn,

  /// &lt;p&gt;The location where the instance launched, if applicable.&lt;/p&gt;
  final pulumi.Input<PlacementResponse?>? placement,

  /// &lt;p&gt;The platform. This value is &lt;code&gt;windows&lt;/code&gt; for Windows instances; otherwise, it is empty.&lt;/p&gt;
  final pulumi.Input<PlatformValuesEnumValueResponse?>? platform,

  /// &lt;p&gt;The platform details value for the instance. For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/billing-info-fields.html'&gt;AMI billing information fields&lt;/a&gt; in the &lt;i&gt;Amazon EC2 User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? platformDetails,

  /// &lt;p&gt;[IPv4 only] The private DNS hostname name assigned to the instance. This DNS hostname can only be used inside the Amazon EC2 network. This name is not available until the instance enters the &lt;code&gt;running&lt;/code&gt; state. &lt;/p&gt; &lt;p&gt;The Amazon-provided DNS server resolves Amazon-provided private DNS hostnames if you've enabled DNS resolution and DNS hostnames in your VPC. If you are not using the Amazon-provided DNS server in your VPC, your custom domain name servers must resolve the hostname as appropriate.&lt;/p&gt;
  final pulumi.Input<String?>? privateDnsName,

  /// &lt;p&gt;The options for the instance hostname.&lt;/p&gt;
  final pulumi.Input<PrivateDnsNameOptionsResponseResponse?>?
  privateDnsNameOptions,

  /// &lt;p&gt;The private IPv4 address assigned to the instance.&lt;/p&gt;
  final pulumi.Input<String?>? privateIpAddress,

  /// &lt;p&gt;The product codes attached to this instance, if applicable.&lt;/p&gt;
  final pulumi.Input<List<ProductCodeResponse>?>? productCodes,

  /// &lt;p&gt;[IPv4 only] The public DNS name assigned to the instance. This name is not available until the instance enters the &lt;code&gt;running&lt;/code&gt; state. This name is only available if you've enabled DNS hostnames for your VPC.&lt;/p&gt;
  final pulumi.Input<String?>? publicDnsName,

  /// &lt;p&gt;The public IPv4 address, or the Carrier IP address assigned to the instance, if applicable.&lt;/p&gt; &lt;p&gt;A Carrier IP address only applies to an instance launched in a subnet associated with a Wavelength Zone.&lt;/p&gt;
  final pulumi.Input<String?>? publicIpAddress,

  /// &lt;p&gt;The RAM disk associated with this instance, if applicable.&lt;/p&gt;
  final pulumi.Input<String?>? ramdiskId,

  /// &lt;p&gt;The device name of the root device volume (for example, &lt;code&gt;/dev/sda1&lt;/code&gt;).&lt;/p&gt;
  final pulumi.Input<String?>? rootDeviceName,

  /// &lt;p&gt;The root device type used by the AMI. The AMI can use an EBS volume or an instance store volume.&lt;/p&gt;
  final pulumi.Input<DeviceTypeEnumValueResponse?>? rootDeviceType,

  /// &lt;p&gt;The security groups for the instance.&lt;/p&gt;
  final pulumi.Input<List<GroupIdentifierResponse>?>? securityGroups,

  /// &lt;p&gt;Indicates whether source/destination checking is enabled.&lt;/p&gt;
  final pulumi.Input<bool?>? sourceDestCheck,

  /// &lt;p&gt;If the request is a Spot Instance request, the ID of the request.&lt;/p&gt;
  final pulumi.Input<String?>? spotInstanceRequestId,

  /// &lt;p&gt;Specifies whether enhanced networking with the Intel 82599 Virtual Function interface is enabled.&lt;/p&gt;
  final pulumi.Input<String?>? sriovNetSupport,

  /// &lt;p&gt;The current state of the instance.&lt;/p&gt;
  final pulumi.Input<InstanceStateResponse?>? state,

  /// &lt;p&gt;The reason for the most recent state transition.&lt;/p&gt;
  final pulumi.Input<StateReasonResponse?>? stateReason,

  /// &lt;p&gt;The reason for the most recent state transition. This might be an empty string.&lt;/p&gt;
  final pulumi.Input<String?>? stateTransitionReason,

  /// &lt;p&gt;The ID of the subnet in which the instance is running.&lt;/p&gt;
  final pulumi.Input<String?>? subnetId,

  /// &lt;p&gt;Any tags assigned to the instance.&lt;/p&gt;
  final pulumi.Input<List<TagResponse>?>? tags,

  /// &lt;p&gt;If the instance is configured for NitroTPM support, the value is &lt;code&gt;v2.0&lt;/code&gt;. For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nitrotpm.html'&gt;NitroTPM&lt;/a&gt; in the &lt;i&gt;Amazon EC2 User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? tpmSupport,

  /// &lt;p&gt;The usage operation value for the instance. For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/billing-info-fields.html'&gt;AMI billing information fields&lt;/a&gt; in the &lt;i&gt;Amazon EC2 User Guide&lt;/i&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? usageOperation,

  /// &lt;p&gt;The time that the usage operation was last updated.&lt;/p&gt;
  final pulumi.Input<String?>? usageOperationUpdateTime,

  /// &lt;p&gt;The virtualization type of the instance.&lt;/p&gt;
  final pulumi.Input<VirtualizationTypeEnumValueResponse?>? virtualizationType,

  /// &lt;p&gt;The ID of the VPC in which the instance is running.&lt;/p&gt;
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amiLaunchIndex': ?amiLaunchIndex,
      'architecture':
          ?pulumi.Input.mapOptionalInputValue<
            ArchitectureValuesEnumValueResponse,
            Map<String, dynamic>
          >(architecture, (value) => value.toMap()),
      'blockDeviceMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceBlockDeviceMappingResponse>,
            List<Map<String, dynamic>>
          >(
            blockDeviceMappings,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceBlockDeviceMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bootMode':
          ?pulumi.Input.mapOptionalInputValue<
            BootModeValuesEnumValueResponse,
            Map<String, dynamic>
          >(bootMode, (value) => value.toMap()),
      'capacityReservationId': ?capacityReservationId,
      'capacityReservationSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityReservationSpecificationResponseResponse,
            Map<String, dynamic>
          >(capacityReservationSpecification, (value) => value.toMap()),
      'clientToken': ?clientToken,
      'cpuOptions':
          ?pulumi.Input.mapOptionalInputValue<
            CpuOptionsResponse,
            Map<String, dynamic>
          >(cpuOptions, (value) => value.toMap()),
      'currentInstanceBootMode':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceBootModeValuesEnumValueResponse,
            Map<String, dynamic>
          >(currentInstanceBootMode, (value) => value.toMap()),
      'ebsOptimized': ?ebsOptimized,
      'elasticGpuAssociations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ElasticGpuAssociationResponse>,
            List<Map<String, dynamic>>
          >(
            elasticGpuAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  ElasticGpuAssociationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'elasticInferenceAcceleratorAssociations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ElasticInferenceAcceleratorAssociationResponse>,
            List<Map<String, dynamic>>
          >(
            elasticInferenceAcceleratorAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  ElasticInferenceAcceleratorAssociationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enaSupport': ?enaSupport,
      'enclaveOptions':
          ?pulumi.Input.mapOptionalInputValue<
            EnclaveOptionsResponse,
            Map<String, dynamic>
          >(enclaveOptions, (value) => value.toMap()),
      'hibernationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            HibernationOptionsResponse,
            Map<String, dynamic>
          >(hibernationOptions, (value) => value.toMap()),
      'hypervisor':
          ?pulumi.Input.mapOptionalInputValue<
            HypervisorTypeEnumValueResponse,
            Map<String, dynamic>
          >(hypervisor, (value) => value.toMap()),
      'iamInstanceProfile':
          ?pulumi.Input.mapOptionalInputValue<
            IamInstanceProfileResponse,
            Map<String, dynamic>
          >(iamInstanceProfile, (value) => value.toMap()),
      'imageId': ?imageId,
      'instanceId': ?instanceId,
      'instanceLifecycle':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceLifecycleTypeEnumValueResponse,
            Map<String, dynamic>
          >(instanceLifecycle, (value) => value.toMap()),
      'instanceType':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceTypeEnumValueResponse,
            Map<String, dynamic>
          >(instanceType, (value) => value.toMap()),
      'ipv6Address': ?ipv6Address,
      'kernelId': ?kernelId,
      'keyName': ?keyName,
      'launchTime': ?launchTime,
      'licenses':
          ?pulumi.Input.mapOptionalInputValue<
            List<LicenseConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            licenses,
            (value) =>
                pulumi.Input.encodeList<
                  LicenseConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maintenanceOptions':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMaintenanceOptionsResponse,
            Map<String, dynamic>
          >(maintenanceOptions, (value) => value.toMap()),
      'metadataOptions':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMetadataOptionsResponseResponse,
            Map<String, dynamic>
          >(metadataOptions, (value) => value.toMap()),
      'monitoring':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringResponse,
            Map<String, dynamic>
          >(monitoring, (value) => value.toMap()),
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceNetworkInterfaceResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceNetworkInterfaceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outpostArn': ?outpostArn,
      'placement':
          ?pulumi.Input.mapOptionalInputValue<
            PlacementResponse,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'platform':
          ?pulumi.Input.mapOptionalInputValue<
            PlatformValuesEnumValueResponse,
            Map<String, dynamic>
          >(platform, (value) => value.toMap()),
      'platformDetails': ?platformDetails,
      'privateDnsName': ?privateDnsName,
      'privateDnsNameOptions':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateDnsNameOptionsResponseResponse,
            Map<String, dynamic>
          >(privateDnsNameOptions, (value) => value.toMap()),
      'privateIpAddress': ?privateIpAddress,
      'productCodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProductCodeResponse>,
            List<Map<String, dynamic>>
          >(
            productCodes,
            (value) =>
                pulumi.Input.encodeList<
                  ProductCodeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicDnsName': ?publicDnsName,
      'publicIpAddress': ?publicIpAddress,
      'ramdiskId': ?ramdiskId,
      'rootDeviceName': ?rootDeviceName,
      'rootDeviceType':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceTypeEnumValueResponse,
            Map<String, dynamic>
          >(rootDeviceType, (value) => value.toMap()),
      'securityGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupIdentifierResponse>,
            List<Map<String, dynamic>>
          >(
            securityGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GroupIdentifierResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceDestCheck': ?sourceDestCheck,
      'spotInstanceRequestId': ?spotInstanceRequestId,
      'sriovNetSupport': ?sriovNetSupport,
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceStateResponse,
            Map<String, dynamic>
          >(state, (value) => value.toMap()),
      'stateReason':
          ?pulumi.Input.mapOptionalInputValue<
            StateReasonResponse,
            Map<String, dynamic>
          >(stateReason, (value) => value.toMap()),
      'stateTransitionReason': ?stateTransitionReason,
      'subnetId': ?subnetId,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tpmSupport': ?tpmSupport,
      'usageOperation': ?usageOperation,
      'usageOperationUpdateTime': ?usageOperationUpdateTime,
      'virtualizationType':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualizationTypeEnumValueResponse,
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
        ArchitectureValuesEnumValueResponse.fromMap,
      ),
      blockDeviceMappings: pulumi.decodeOptionalInput(
        map['blockDeviceMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceBlockDeviceMappingResponse.fromMap,
        ),
      ),
      bootMode: pulumi.decodeOptionalObjectInput(
        map['bootMode'],
        BootModeValuesEnumValueResponse.fromMap,
      ),
      capacityReservationId: pulumi.decodeOptionalInput(
        map['capacityReservationId'],
        pulumi.decodeString,
      ),
      capacityReservationSpecification: pulumi.decodeOptionalObjectInput(
        map['capacityReservationSpecification'],
        CapacityReservationSpecificationResponseResponse.fromMap,
      ),
      clientToken: pulumi.decodeOptionalInput(
        map['clientToken'],
        pulumi.decodeString,
      ),
      cpuOptions: pulumi.decodeOptionalObjectInput(
        map['cpuOptions'],
        CpuOptionsResponse.fromMap,
      ),
      currentInstanceBootMode: pulumi.decodeOptionalObjectInput(
        map['currentInstanceBootMode'],
        InstanceBootModeValuesEnumValueResponse.fromMap,
      ),
      ebsOptimized: pulumi.decodeOptionalInput(
        map['ebsOptimized'],
        pulumi.decodeBool,
      ),
      elasticGpuAssociations: pulumi.decodeOptionalInput(
        map['elasticGpuAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          ElasticGpuAssociationResponse.fromMap,
        ),
      ),
      elasticInferenceAcceleratorAssociations: pulumi.decodeOptionalInput(
        map['elasticInferenceAcceleratorAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          ElasticInferenceAcceleratorAssociationResponse.fromMap,
        ),
      ),
      enaSupport: pulumi.decodeOptionalInput(
        map['enaSupport'],
        pulumi.decodeBool,
      ),
      enclaveOptions: pulumi.decodeOptionalObjectInput(
        map['enclaveOptions'],
        EnclaveOptionsResponse.fromMap,
      ),
      hibernationOptions: pulumi.decodeOptionalObjectInput(
        map['hibernationOptions'],
        HibernationOptionsResponse.fromMap,
      ),
      hypervisor: pulumi.decodeOptionalObjectInput(
        map['hypervisor'],
        HypervisorTypeEnumValueResponse.fromMap,
      ),
      iamInstanceProfile: pulumi.decodeOptionalObjectInput(
        map['iamInstanceProfile'],
        IamInstanceProfileResponse.fromMap,
      ),
      imageId: pulumi.decodeOptionalInput(map['imageId'], pulumi.decodeString),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      instanceLifecycle: pulumi.decodeOptionalObjectInput(
        map['instanceLifecycle'],
        InstanceLifecycleTypeEnumValueResponse.fromMap,
      ),
      instanceType: pulumi.decodeOptionalObjectInput(
        map['instanceType'],
        InstanceTypeEnumValueResponse.fromMap,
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
        (value) => pulumi.decodeObjectList(
          value,
          LicenseConfigurationResponse.fromMap,
        ),
      ),
      maintenanceOptions: pulumi.decodeOptionalObjectInput(
        map['maintenanceOptions'],
        InstanceMaintenanceOptionsResponse.fromMap,
      ),
      metadataOptions: pulumi.decodeOptionalObjectInput(
        map['metadataOptions'],
        InstanceMetadataOptionsResponseResponse.fromMap,
      ),
      monitoring: pulumi.decodeOptionalObjectInput(
        map['monitoring'],
        MonitoringResponse.fromMap,
      ),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceNetworkInterfaceResponse.fromMap,
        ),
      ),
      outpostArn: pulumi.decodeOptionalInput(
        map['outpostArn'],
        pulumi.decodeString,
      ),
      placement: pulumi.decodeOptionalObjectInput(
        map['placement'],
        PlacementResponse.fromMap,
      ),
      platform: pulumi.decodeOptionalObjectInput(
        map['platform'],
        PlatformValuesEnumValueResponse.fromMap,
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
        PrivateDnsNameOptionsResponseResponse.fromMap,
      ),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      productCodes: pulumi.decodeOptionalInput(
        map['productCodes'],
        (value) => pulumi.decodeObjectList(value, ProductCodeResponse.fromMap),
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
        DeviceTypeEnumValueResponse.fromMap,
      ),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) =>
            pulumi.decodeObjectList(value, GroupIdentifierResponse.fromMap),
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
        InstanceStateResponse.fromMap,
      ),
      stateReason: pulumi.decodeOptionalObjectInput(
        map['stateReason'],
        StateReasonResponse.fromMap,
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
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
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
        VirtualizationTypeEnumValueResponse.fromMap,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
