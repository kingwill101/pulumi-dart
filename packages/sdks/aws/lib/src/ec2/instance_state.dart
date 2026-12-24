// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_capacity_reservation_specification.dart';
import 'instance_cpu_options.dart';
import 'instance_credit_specification.dart';
import 'instance_ebs_block_device.dart';
import 'instance_enclave_options.dart';
import 'instance_ephemeral_block_device.dart';
import 'instance_instance_market_options.dart';
import 'instance_launch_template.dart';
import 'instance_maintenance_options.dart';
import 'instance_metadata_options.dart';
import 'instance_network_interface.dart';
import 'instance_primary_network_interface.dart';
import 'instance_private_dns_name_options.dart';
import 'instance_root_block_device.dart';
import 'instance_secondary_network_interface.dart';

/// Input properties used for looking up and filtering Instance resources.
class const InstanceState({
  /// AMI to use for the instance. Required unless `launchTemplate` is specified and the Launch Template specifies an AMI. If an AMI is specified in the Launch Template, setting `ami` will override the AMI specified in the Launch Template.
  final pulumi.Input<String?>? ami,

  /// ARN of the instance.
  final pulumi.Input<String?>? arn,

  /// Whether to associate a public IP address with an instance in a VPC.
  final pulumi.Input<bool?>? associatePublicIpAddress,

  /// AZ to start the instance in.
  final pulumi.Input<String?>? availabilityZone,

  /// Describes an instance's Capacity Reservation targeting option. See Capacity Reservation Specification below for more details.
  final pulumi.Input<InstanceCapacityReservationSpecification?>?
  capacityReservationSpecification,

  /// The CPU options for the instance. See CPU Options below for more details.
  final pulumi.Input<InstanceCpuOptions?>? cpuOptions,

  /// Configuration block for customizing the credit specification of the instance. See Credit Specification below for more details. This provider will only perform drift detection of its value when present in a configuration. Removing this configuration on existing instances will only stop managing it. It will not change the configuration back to the default for the instance type.
  final pulumi.Input<InstanceCreditSpecification?>? creditSpecification,

  /// If true, enables [EC2 Instance Stop Protection](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Stop_Start.html#Using_StopProtection).
  final pulumi.Input<bool?>? disableApiStop,

  /// If true, enables [EC2 Instance Termination Protection](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/terminating-instances.html#Using_ChangingDisableAPITermination).
  final pulumi.Input<bool?>? disableApiTermination,

  /// One or more configuration blocks with additional EBS block devices to attach to the instance. Block device configurations only apply on resource creation. See Block Devices below for details on attributes and drift detection. When accessing this as an attribute reference, it is a set of objects.
  final pulumi.Input<List<InstanceEbsBlockDevice>?>? ebsBlockDevices,

  /// If true, the launched EC2 instance will be EBS-optimized. Note that if this is not set on an instance type that is optimized by default then this will show as disabled but if the instance type is optimized by default then there is no need to set this and there is no effect to disabling it. See the [EBS Optimized section](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/EBSOptimized.html) of the AWS User Guide for more information.
  final pulumi.Input<bool?>? ebsOptimized,

  /// Whether to assign a primary IPv6 Global Unicast Address (GUA) to the instance when launched in a dual-stack or IPv6-only subnet. A primary IPv6 address ensures a consistent IPv6 address for the instance and is automatically assigned by AWS to the ENI. Once enabled, the first IPv6 GUA becomes the primary IPv6 address and cannot be disabled. The primary IPv6 address remains until the instance is terminated or the ENI is detached. Disabling `enablePrimaryIpv6` after it has been enabled forces recreation of the instance.
  final pulumi.Input<bool?>? enablePrimaryIpv6,

  /// Enable Nitro Enclaves on launched instances. See Enclave Options below for more details.
  final pulumi.Input<InstanceEnclaveOptions?>? enclaveOptions,

  /// One or more configuration blocks to customize Ephemeral (also known as "Instance Store") volumes on the instance. See Block Devices below for details. When accessing this as an attribute reference, it is a set of objects.
  final pulumi.Input<List<InstanceEphemeralBlockDevice>?>?
  ephemeralBlockDevices,

  /// Destroys instance even if `disableApiTermination` or `disableApiStop` is set to `true`. Defaults to `false`. Once this parameter is set to `true`, a successful `pulumi up` run before a destroy is required to update this value in the resource state. Without a successful `pulumi up` after this parameter is set, this flag will have no effect. If setting this field in the same operation that would require replacing the instance or destroying the instance, this flag will not work. Additionally when importing an instance, a successful `pulumi up` is required to set this value in state before it will take effect on a destroy operation.
  final pulumi.Input<bool?>? forceDestroy,

  /// If true, wait for password data to become available and retrieve it. Useful for getting the administrator password for instances running Microsoft Windows. The password data is exported to the `passwordData` attribute. See [GetPasswordData](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_GetPasswordData.html) for more information.
  final pulumi.Input<bool?>? getPasswordData,

  /// If true, the launched EC2 instance will support hibernation.
  final pulumi.Input<bool?>? hibernation,

  /// ID of a dedicated host that the instance will be assigned to. Use when an instance is to be launched on a specific dedicated host.
  final pulumi.Input<String?>? hostId,

  /// ARN of the host resource group in which to launch the instances. If you specify an ARN, omit the `tenancy` parameter or set it to `host`.
  final pulumi.Input<String?>? hostResourceGroupArn,

  /// IAM Instance Profile to launch the instance with. Specified as the name of the Instance Profile. Ensure your credentials have the correct permission to assign the instance profile according to the [EC2 documentation](http://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_switch-role-ec2.html#roles-usingrole-ec2instance-permissions), notably `iam:PassRole`.
  final pulumi.Input<dynamic>? iamInstanceProfile,

  /// Shutdown behavior for the instance. Amazon defaults this to `stop` for EBS-backed instances and `terminate` for instance-store instances. Cannot be set on instance-store instances. See [Shutdown Behavior](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/terminating-instances.html#Using_ChangingInstanceInitiatedShutdownBehavior) for more information.
  final pulumi.Input<String?>? instanceInitiatedShutdownBehavior,

  /// Indicates whether this is a Spot Instance or a Scheduled Instance.
  final pulumi.Input<String?>? instanceLifecycle,

  /// Describes the market (purchasing) option for the instances. See Market Options below for details on attributes.
  final pulumi.Input<InstanceInstanceMarketOptions?>? instanceMarketOptions,

  /// State of the instance. One of: `pending`, `running`, `shutting-down`, `terminated`, `stopping`, `stopped`. See [Instance Lifecycle](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-lifecycle.html) for more information.
  final pulumi.Input<String?>? instanceState,

  /// Instance type to use for the instance. Required unless `launchTemplate` is specified and the Launch Template specifies an instance type. If an instance type is specified in the Launch Template, setting `instanceType` will override the instance type specified in the Launch Template. Updates to this field will trigger a stop/start of the EC2 instance.
  final pulumi.Input<dynamic>? instanceType,

  /// Number of IPv6 addresses to associate with the primary network interface. Amazon EC2 chooses the IPv6 addresses from the range of your subnet.
  final pulumi.Input<int?>? ipv6AddressCount,

  /// Specify one or more IPv6 addresses from the range of the subnet to associate with the primary network interface
  final pulumi.Input<List<String>?>? ipv6Addresses,

  /// Key name of the Key Pair to use for the instance; which can be managed using the `aws.ec2.KeyPair` resource.
  final pulumi.Input<String?>? keyName,

  /// Specifies a Launch Template to configure the instance. Parameters configured on this resource will override the corresponding parameters in the Launch Template. See Launch Template Specification below for more details.
  final pulumi.Input<InstanceLaunchTemplate?>? launchTemplate,

  /// Maintenance and recovery options for the instance. See Maintenance Options below for more details.
  final pulumi.Input<InstanceMaintenanceOptions?>? maintenanceOptions,

  /// Customize the metadata options of the instance. See Metadata Options below for more details.
  final pulumi.Input<InstanceMetadataOptions?>? metadataOptions,

  /// If true, the launched EC2 instance will have detailed monitoring enabled. (Available since v0.6.0)
  final pulumi.Input<bool?>? monitoring,

  /// Customize network interfaces to be attached at instance boot time. See Network Interfaces below for more details.
  final pulumi.Input<List<InstanceNetworkInterface>?>? networkInterfaces,

  /// ARN of the Outpost the instance is assigned to.
  final pulumi.Input<String?>? outpostArn,

  /// Base-64 encoded encrypted password data for the instance. Useful for getting the administrator password for instances running Microsoft Windows. This attribute is only exported if `getPasswordData` is true. Note that this encrypted value will be stored in the state file, as with all exported attributes. See [GetPasswordData](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_GetPasswordData.html) for more information.
  final pulumi.Input<String?>? passwordData,

  /// Placement Group to start the instance in. Conflicts with `placementGroupId`. Updating this argument stops and restarts the EC2 instance, except for Spot Instances and instances with `disableApiStop` and `forceDestroy` enabled, which are replaced.
  final pulumi.Input<String?>? placementGroup,

  /// Placement Group ID to start the instance in. Conflicts with `placementGroup`. Updating this argument stops and restarts the EC2 instance, except for Spot Instances and instances with `disableApiStop` and `forceDestroy` enabled, which are replaced.
  final pulumi.Input<String?>? placementGroupId,

  /// Number of the partition the instance is in. Valid only if the `aws.ec2.PlacementGroup` resource's `strategy` argument is set to `"partition"`. Updating this argument stops and restarts the EC2 instance, except for Spot Instances and instances with `disableApiStop` and `forceDestroy` enabled, which are replaced.
  final pulumi.Input<int?>? placementPartitionNumber,

  /// The primary network interface. See Primary Network Interface below.
  final pulumi.Input<InstancePrimaryNetworkInterface?>? primaryNetworkInterface,

  /// ID of the instance's primary network interface.
  final pulumi.Input<String?>? primaryNetworkInterfaceId,

  /// Private DNS name assigned to the instance. Can only be used inside the Amazon EC2, and only available if you've enabled DNS hostnames for your VPC.
  final pulumi.Input<String?>? privateDns,

  /// Options for the instance hostname. The default values are inherited from the subnet. See Private DNS Name Options below for more details.
  final pulumi.Input<InstancePrivateDnsNameOptions?>? privateDnsNameOptions,

  /// Private IP address to associate with the instance in a VPC.
  final pulumi.Input<String?>? privateIp,

  /// Public DNS name assigned to the instance. For EC2-VPC, this is only available if you've enabled DNS hostnames for your VPC.
  final pulumi.Input<String?>? publicDns,

  /// Public IP address assigned to the instance, if applicable. **NOTE**: If you are using an `aws.ec2.Eip` with your instance, you should refer to the EIP's address directly and not use `publicIp` as this field will change after the EIP is attached.
  final pulumi.Input<String?>? publicIp,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block to customize details about the root block device of the instance. See Block Devices below for details. When accessing this as an attribute reference, it is a list containing one object.
  final pulumi.Input<InstanceRootBlockDevice?>? rootBlockDevice,

  /// One or more secondary network interfaces to attach to the instance at launch time. See Secondary Network Interface below for more details.
  final pulumi.Input<List<InstanceSecondaryNetworkInterface>?>?
  secondaryNetworkInterfaces,

  /// List of secondary private IPv4 addresses to assign to the instance's primary network interface (eth0) in a VPC. Can only be assigned to the primary network interface (eth0) attached at instance creation, not a pre-existing network interface i.e., referenced in a `networkInterface` block. Refer to the [Elastic network interfaces documentation](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using-eni.html#AvailableIpPerENI) to see the maximum number of private IP addresses allowed per instance type.
  final pulumi.Input<List<String>?>? secondaryPrivateIps,

  /// List of security group names to associate with.
  ///
  /// &gt; **NOTE:** If you are creating Instances in a VPC, use `vpcSecurityGroupIds` instead.
  final pulumi.Input<List<String>?>? securityGroups,

  /// Controls if traffic is routed to the instance when the destination address does not match the instance. Used for NAT or VPNs. Defaults true.
  final pulumi.Input<bool?>? sourceDestCheck,

  /// If the request is a Spot Instance request, the ID of the request.
  final pulumi.Input<String?>? spotInstanceRequestId,

  /// VPC Subnet ID to launch in.
  final pulumi.Input<String?>? subnetId,

  /// Map of tags to assign to the resource. Note that these tags apply to the instance and not block storage devices. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Tenancy of the instance (if the instance is running in a VPC). An instance with a tenancy of `dedicated` runs on single-tenant hardware. The `host` tenancy is not supported for the import-instance command. Valid values are `default`, `dedicated`, and `host`.
  final pulumi.Input<dynamic>? tenancy,

  /// User data to provide when launching the instance. Do not pass gzip-compressed data via this argument; see `userDataBase64` instead. Updates to this field will trigger a stop/start of the EC2 instance by default. If the `userDataReplaceOnChange` is set then updates to this field will trigger a destroy and recreate of the EC2 instance.
  final pulumi.Input<String?>? userData,

  /// Can be used instead of `userData` to pass base64-encoded binary data directly. Use this instead of `userData` whenever the value is not a valid UTF-8 string. For example, gzip-encoded user data must be base64-encoded and passed via this argument to avoid corruption. Updates to this field will trigger a stop/start of the EC2 instance by default. If the `userDataReplaceOnChange` is set then updates to this field will trigger a destroy and recreate of the EC2 instance.
  final pulumi.Input<String?>? userDataBase64,

  /// When used in combination with `userData` or `userDataBase64` will trigger a destroy and recreate of the EC2 instance when set to `true`. Defaults to `false` if not set.
  final pulumi.Input<bool?>? userDataReplaceOnChange,

  /// Map of tags to assign, at instance-creation time, to root and EBS volumes.
  ///
  /// &gt; **NOTE:** Do not use `volumeTags` if you plan to manage block device tags outside the `aws.ec2.Instance` configuration, such as using `tags` in an `aws.ebs.Volume` resource attached via `aws.ec2.VolumeAttachment`. Doing so will result in resource cycling and inconsistent behavior.
  final pulumi.Input<Map<String, String>?>? volumeTags,

  /// List of security group IDs to associate with.
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ami': ?ami,
      'arn': ?arn,
      'associatePublicIpAddress': ?associatePublicIpAddress,
      'availabilityZone': ?availabilityZone,
      'capacityReservationSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceCapacityReservationSpecification,
            Map<String, dynamic>
          >(capacityReservationSpecification, (value) => value.toMap()),
      'cpuOptions':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceCpuOptions,
            Map<String, dynamic>
          >(cpuOptions, (value) => value.toMap()),
      'creditSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceCreditSpecification,
            Map<String, dynamic>
          >(creditSpecification, (value) => value.toMap()),
      'disableApiStop': ?disableApiStop,
      'disableApiTermination': ?disableApiTermination,
      'ebsBlockDevices':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceEbsBlockDevice>,
            List<Map<String, dynamic>>
          >(
            ebsBlockDevices,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceEbsBlockDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ebsOptimized': ?ebsOptimized,
      'enablePrimaryIpv6': ?enablePrimaryIpv6,
      'enclaveOptions':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceEnclaveOptions,
            Map<String, dynamic>
          >(enclaveOptions, (value) => value.toMap()),
      'ephemeralBlockDevices':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceEphemeralBlockDevice>,
            List<Map<String, dynamic>>
          >(
            ephemeralBlockDevices,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceEphemeralBlockDevice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'forceDestroy': ?forceDestroy,
      'getPasswordData': ?getPasswordData,
      'hibernation': ?hibernation,
      'hostId': ?hostId,
      'hostResourceGroupArn': ?hostResourceGroupArn,
      'iamInstanceProfile': ?iamInstanceProfile,
      'instanceInitiatedShutdownBehavior': ?instanceInitiatedShutdownBehavior,
      'instanceLifecycle': ?instanceLifecycle,
      'instanceMarketOptions':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceInstanceMarketOptions,
            Map<String, dynamic>
          >(instanceMarketOptions, (value) => value.toMap()),
      'instanceState': ?instanceState,
      'instanceType': ?instanceType,
      'ipv6AddressCount': ?ipv6AddressCount,
      'ipv6Addresses': ?ipv6Addresses,
      'keyName': ?keyName,
      'launchTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceLaunchTemplate,
            Map<String, dynamic>
          >(launchTemplate, (value) => value.toMap()),
      'maintenanceOptions':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMaintenanceOptions,
            Map<String, dynamic>
          >(maintenanceOptions, (value) => value.toMap()),
      'metadataOptions':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMetadataOptions,
            Map<String, dynamic>
          >(metadataOptions, (value) => value.toMap()),
      'monitoring': ?monitoring,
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
      'passwordData': ?passwordData,
      'placementGroup': ?placementGroup,
      'placementGroupId': ?placementGroupId,
      'placementPartitionNumber': ?placementPartitionNumber,
      'primaryNetworkInterface':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePrimaryNetworkInterface,
            Map<String, dynamic>
          >(primaryNetworkInterface, (value) => value.toMap()),
      'primaryNetworkInterfaceId': ?primaryNetworkInterfaceId,
      'privateDns': ?privateDns,
      'privateDnsNameOptions':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePrivateDnsNameOptions,
            Map<String, dynamic>
          >(privateDnsNameOptions, (value) => value.toMap()),
      'privateIp': ?privateIp,
      'publicDns': ?publicDns,
      'publicIp': ?publicIp,
      'region': ?region,
      'rootBlockDevice':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceRootBlockDevice,
            Map<String, dynamic>
          >(rootBlockDevice, (value) => value.toMap()),
      'secondaryNetworkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceSecondaryNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            secondaryNetworkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceSecondaryNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secondaryPrivateIps': ?secondaryPrivateIps,
      'securityGroups': ?securityGroups,
      'sourceDestCheck': ?sourceDestCheck,
      'spotInstanceRequestId': ?spotInstanceRequestId,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tenancy': ?tenancy,
      'userData': ?userData,
      'userDataBase64': ?userDataBase64,
      'userDataReplaceOnChange': ?userDataReplaceOnChange,
      'volumeTags': ?volumeTags,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ami: pulumi.decodeOptionalInput(map['ami'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      associatePublicIpAddress: pulumi.decodeOptionalInput(
        map['associatePublicIpAddress'],
        pulumi.decodeBool,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      capacityReservationSpecification: pulumi.decodeOptionalObjectInput(
        map['capacityReservationSpecification'],
        InstanceCapacityReservationSpecification.fromMap,
      ),
      cpuOptions: pulumi.decodeOptionalObjectInput(
        map['cpuOptions'],
        InstanceCpuOptions.fromMap,
      ),
      creditSpecification: pulumi.decodeOptionalObjectInput(
        map['creditSpecification'],
        InstanceCreditSpecification.fromMap,
      ),
      disableApiStop: pulumi.decodeOptionalInput(
        map['disableApiStop'],
        pulumi.decodeBool,
      ),
      disableApiTermination: pulumi.decodeOptionalInput(
        map['disableApiTermination'],
        pulumi.decodeBool,
      ),
      ebsBlockDevices: pulumi.decodeOptionalInput(
        map['ebsBlockDevices'],
        (value) =>
            pulumi.decodeObjectList(value, InstanceEbsBlockDevice.fromMap),
      ),
      ebsOptimized: pulumi.decodeOptionalInput(
        map['ebsOptimized'],
        pulumi.decodeBool,
      ),
      enablePrimaryIpv6: pulumi.decodeOptionalInput(
        map['enablePrimaryIpv6'],
        pulumi.decodeBool,
      ),
      enclaveOptions: pulumi.decodeOptionalObjectInput(
        map['enclaveOptions'],
        InstanceEnclaveOptions.fromMap,
      ),
      ephemeralBlockDevices: pulumi.decodeOptionalInput(
        map['ephemeralBlockDevices'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceEphemeralBlockDevice.fromMap,
        ),
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      getPasswordData: pulumi.decodeOptionalInput(
        map['getPasswordData'],
        pulumi.decodeBool,
      ),
      hibernation: pulumi.decodeOptionalInput(
        map['hibernation'],
        pulumi.decodeBool,
      ),
      hostId: pulumi.decodeOptionalInput(map['hostId'], pulumi.decodeString),
      hostResourceGroupArn: pulumi.decodeOptionalInput(
        map['hostResourceGroupArn'],
        pulumi.decodeString,
      ),
      iamInstanceProfile: pulumi.decodeOptionalInput(
        map['iamInstanceProfile'],
        (value) => value,
      ),
      instanceInitiatedShutdownBehavior: pulumi.decodeOptionalInput(
        map['instanceInitiatedShutdownBehavior'],
        pulumi.decodeString,
      ),
      instanceLifecycle: pulumi.decodeOptionalInput(
        map['instanceLifecycle'],
        pulumi.decodeString,
      ),
      instanceMarketOptions: pulumi.decodeOptionalObjectInput(
        map['instanceMarketOptions'],
        InstanceInstanceMarketOptions.fromMap,
      ),
      instanceState: pulumi.decodeOptionalInput(
        map['instanceState'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        (value) => value,
      ),
      ipv6AddressCount: pulumi.decodeOptionalInput(
        map['ipv6AddressCount'],
        pulumi.decodeInt,
      ),
      ipv6Addresses: pulumi.decodeOptionalInput(
        map['ipv6Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      launchTemplate: pulumi.decodeOptionalObjectInput(
        map['launchTemplate'],
        InstanceLaunchTemplate.fromMap,
      ),
      maintenanceOptions: pulumi.decodeOptionalObjectInput(
        map['maintenanceOptions'],
        InstanceMaintenanceOptions.fromMap,
      ),
      metadataOptions: pulumi.decodeOptionalObjectInput(
        map['metadataOptions'],
        InstanceMetadataOptions.fromMap,
      ),
      monitoring: pulumi.decodeOptionalInput(
        map['monitoring'],
        pulumi.decodeBool,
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
      passwordData: pulumi.decodeOptionalInput(
        map['passwordData'],
        pulumi.decodeString,
      ),
      placementGroup: pulumi.decodeOptionalInput(
        map['placementGroup'],
        pulumi.decodeString,
      ),
      placementGroupId: pulumi.decodeOptionalInput(
        map['placementGroupId'],
        pulumi.decodeString,
      ),
      placementPartitionNumber: pulumi.decodeOptionalInput(
        map['placementPartitionNumber'],
        pulumi.decodeInt,
      ),
      primaryNetworkInterface: pulumi.decodeOptionalObjectInput(
        map['primaryNetworkInterface'],
        InstancePrimaryNetworkInterface.fromMap,
      ),
      primaryNetworkInterfaceId: pulumi.decodeOptionalInput(
        map['primaryNetworkInterfaceId'],
        pulumi.decodeString,
      ),
      privateDns: pulumi.decodeOptionalInput(
        map['privateDns'],
        pulumi.decodeString,
      ),
      privateDnsNameOptions: pulumi.decodeOptionalObjectInput(
        map['privateDnsNameOptions'],
        InstancePrivateDnsNameOptions.fromMap,
      ),
      privateIp: pulumi.decodeOptionalInput(
        map['privateIp'],
        pulumi.decodeString,
      ),
      publicDns: pulumi.decodeOptionalInput(
        map['publicDns'],
        pulumi.decodeString,
      ),
      publicIp: pulumi.decodeOptionalInput(
        map['publicIp'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rootBlockDevice: pulumi.decodeOptionalObjectInput(
        map['rootBlockDevice'],
        InstanceRootBlockDevice.fromMap,
      ),
      secondaryNetworkInterfaces: pulumi.decodeOptionalInput(
        map['secondaryNetworkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          InstanceSecondaryNetworkInterface.fromMap,
        ),
      ),
      secondaryPrivateIps: pulumi.decodeOptionalInput(
        map['secondaryPrivateIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceDestCheck: pulumi.decodeOptionalInput(
        map['sourceDestCheck'],
        pulumi.decodeBool,
      ),
      spotInstanceRequestId: pulumi.decodeOptionalInput(
        map['spotInstanceRequestId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenancy: pulumi.decodeOptionalInput(map['tenancy'], (value) => value),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
      userDataBase64: pulumi.decodeOptionalInput(
        map['userDataBase64'],
        pulumi.decodeString,
      ),
      userDataReplaceOnChange: pulumi.decodeOptionalInput(
        map['userDataReplaceOnChange'],
        pulumi.decodeBool,
      ),
      volumeTags: pulumi.decodeOptionalInput(
        map['volumeTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
