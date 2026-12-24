// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_credit_specification.dart';
import 'get_instance_ebs_block_device.dart';
import 'get_instance_enclave_option.dart';
import 'get_instance_ephemeral_block_device.dart';
import 'get_instance_filter.dart';
import 'get_instance_maintenance_option.dart';
import 'get_instance_metadata_option.dart';
import 'get_instance_private_dns_name_option.dart';
import 'get_instance_root_block_device.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  /// ID of the AMI used to launch the instance.
  final String? ami,

  /// ARN of the instance.
  final String? arn,

  /// Whether or not the Instance is associated with a public IP address or not (Boolean).
  final bool? associatePublicIpAddress,

  /// Availability zone of the Instance.
  final String? availabilityZone,

  /// Credit specification of the Instance.
  final List<GetInstanceCreditSpecification>? creditSpecifications,

  /// Whether or not EC2 Instance Stop Protection](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Stop_Start.html#Using_StopProtection) is enabled (Boolean).
  final bool? disableApiStop,

  /// Whether or not [EC2 Instance Termination Protection](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/terminating-instances.html#Using_ChangingDisableAPITermination) is enabled (Boolean).
  final bool? disableApiTermination,

  /// EBS block device mappings of the Instance.
  final List<GetInstanceEbsBlockDevice>? ebsBlockDevices,

  /// Whether the Instance is EBS optimized or not (Boolean).
  final bool? ebsOptimized,

  /// Enclave options of the instance.
  final List<GetInstanceEnclaveOption>? enclaveOptions,

  /// Ephemeral block device mappings of the Instance.
  final List<GetInstanceEphemeralBlockDevice>? ephemeralBlockDevices,
  final List<GetInstanceFilter>? filters,
  final bool? getPasswordData,
  final bool? getUserData,

  /// ID of the dedicated host the instance will be assigned to.
  final String? hostId,

  /// ARN of the host resource group the instance is associated with.
  final String? hostResourceGroupArn,

  /// Name of the instance profile associated with the Instance.
  final String? iamInstanceProfile,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceId,

  /// State of the instance. One of: `pending`, `running`, `shutting-down`, `terminated`, `stopping`, `stopped`. See [Instance Lifecycle](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-lifecycle.html) for more information.
  final String? instanceState,
  final Map<String, String>? instanceTags,

  /// Type of the Instance.
  final String? instanceType,

  /// IPv6 addresses associated to the Instance, if applicable. **NOTE**: Unlike the IPv4 address, this doesn't change if you attach an EIP to the instance.
  final List<String>? ipv6Addresses,

  /// Key name of the Instance.
  final String? keyName,

  /// Time the instance was launched.
  final String? launchTime,

  /// Maintenance and recovery options for the instance.
  final List<GetInstanceMaintenanceOption>? maintenanceOptions,

  /// Metadata options of the Instance.
  final List<GetInstanceMetadataOption>? metadataOptions,

  /// Whether detailed monitoring is enabled or disabled for the Instance (Boolean).
  final bool? monitoring,

  /// ID of the network interface that was created with the Instance.
  final String? networkInterfaceId,

  /// ARN of the Outpost.
  final String? outpostArn,

  /// Base-64 encoded encrypted password data for the instance. Useful for getting the administrator password for instances running Microsoft Windows. This attribute is only exported if `getPasswordData` is true. See [GetPasswordData](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_GetPasswordData.html) for more information.
  final String? passwordData,

  /// Placement group of the Instance.
  final String? placementGroup,

  /// Placement group ID of the Instance.
  final String? placementGroupId,

  /// Number of the partition the instance is in.
  final int? placementPartitionNumber,

  /// Private DNS name assigned to the Instance. Can only be used inside the Amazon EC2, and only available if you've enabled DNS hostnames for your VPC.
  final String? privateDns,

  /// Options for the instance hostname.
  final List<GetInstancePrivateDnsNameOption>? privateDnsNameOptions,

  /// Private IP address assigned to the Instance.
  final String? privateIp,

  /// Public DNS name assigned to the Instance. For EC2-VPC, this is only available if you've enabled DNS hostnames for your VPC.
  final String? publicDns,

  /// Public IP address assigned to the Instance, if applicable. **NOTE**: If you are using an `aws.ec2.Eip` with your instance, you should refer to the EIP's address directly and not use `publicIp`, as this field will change after the EIP is attached.
  final String? publicIp,
  final String? region,

  /// Root block device mappings of the Instance
  final List<GetInstanceRootBlockDevice>? rootBlockDevices,

  /// Secondary private IPv4 addresses assigned to the instance's primary network interface (eth0) in a VPC.
  final List<String>? secondaryPrivateIps,

  /// Associated security groups.
  final List<String>? securityGroups,

  /// Whether the network interface performs source/destination checking (Boolean).
  final bool? sourceDestCheck,

  /// VPC subnet ID.
  final String? subnetId,

  /// Map of tags assigned to the Instance.
  final Map<String, String>? tags,

  /// Tenancy of the instance: `dedicated`, `default`, `host`.
  final String? tenancy,

  /// SHA-1 hash of User Data supplied to the Instance.
  final String? userData,

  /// Base64 encoded contents of User Data supplied to the Instance. This attribute is only exported if `getUserData` is true.
  final String? userDataBase64,

  /// Associated security groups in a non-default VPC.
  final List<String>? vpcSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ami': ?ami,
      'arn': ?arn,
      'associatePublicIpAddress': ?associatePublicIpAddress,
      'availabilityZone': ?availabilityZone,
      'creditSpecifications': ?switch (creditSpecifications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceCreditSpecification,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'disableApiStop': ?disableApiStop,
      'disableApiTermination': ?disableApiTermination,
      'ebsBlockDevices': ?switch (ebsBlockDevices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceEbsBlockDevice,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ebsOptimized': ?ebsOptimized,
      'enclaveOptions': ?switch (enclaveOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceEnclaveOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ephemeralBlockDevices': ?switch (ephemeralBlockDevices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceEphemeralBlockDevice,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstanceFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'getPasswordData': ?getPasswordData,
      'getUserData': ?getUserData,
      'hostId': ?hostId,
      'hostResourceGroupArn': ?hostResourceGroupArn,
      'iamInstanceProfile': ?iamInstanceProfile,
      'id': ?id,
      'instanceId': ?instanceId,
      'instanceState': ?instanceState,
      'instanceTags': ?instanceTags,
      'instanceType': ?instanceType,
      'ipv6Addresses': ?ipv6Addresses,
      'keyName': ?keyName,
      'launchTime': ?launchTime,
      'maintenanceOptions': ?switch (maintenanceOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceMaintenanceOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'metadataOptions': ?switch (metadataOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceMetadataOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'monitoring': ?monitoring,
      'networkInterfaceId': ?networkInterfaceId,
      'outpostArn': ?outpostArn,
      'passwordData': ?passwordData,
      'placementGroup': ?placementGroup,
      'placementGroupId': ?placementGroupId,
      'placementPartitionNumber': ?placementPartitionNumber,
      'privateDns': ?privateDns,
      'privateDnsNameOptions': ?switch (privateDnsNameOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstancePrivateDnsNameOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'privateIp': ?privateIp,
      'publicDns': ?publicDns,
      'publicIp': ?publicIp,
      'region': ?region,
      'rootBlockDevices': ?switch (rootBlockDevices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceRootBlockDevice,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'secondaryPrivateIps': ?secondaryPrivateIps,
      'securityGroups': ?securityGroups,
      'sourceDestCheck': ?sourceDestCheck,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'tenancy': ?tenancy,
      'userData': ?userData,
      'userDataBase64': ?userDataBase64,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ami: pulumi.decodeOptional(map['ami'], pulumi.decodeString),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      associatePublicIpAddress: pulumi.decodeOptional(
        map['associatePublicIpAddress'],
        pulumi.decodeBool,
      ),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      creditSpecifications: pulumi.decodeOptional(
        map['creditSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceCreditSpecification.fromMap,
        ),
      ),
      disableApiStop: pulumi.decodeOptional(
        map['disableApiStop'],
        pulumi.decodeBool,
      ),
      disableApiTermination: pulumi.decodeOptional(
        map['disableApiTermination'],
        pulumi.decodeBool,
      ),
      ebsBlockDevices: pulumi.decodeOptional(
        map['ebsBlockDevices'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceEbsBlockDevice.fromMap),
      ),
      ebsOptimized: pulumi.decodeOptional(
        map['ebsOptimized'],
        pulumi.decodeBool,
      ),
      enclaveOptions: pulumi.decodeOptional(
        map['enclaveOptions'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceEnclaveOption.fromMap),
      ),
      ephemeralBlockDevices: pulumi.decodeOptional(
        map['ephemeralBlockDevices'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceEphemeralBlockDevice.fromMap,
        ),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetInstanceFilter.fromMap),
      ),
      getPasswordData: pulumi.decodeOptional(
        map['getPasswordData'],
        pulumi.decodeBool,
      ),
      getUserData: pulumi.decodeOptional(map['getUserData'], pulumi.decodeBool),
      hostId: pulumi.decodeOptional(map['hostId'], pulumi.decodeString),
      hostResourceGroupArn: pulumi.decodeOptional(
        map['hostResourceGroupArn'],
        pulumi.decodeString,
      ),
      iamInstanceProfile: pulumi.decodeOptional(
        map['iamInstanceProfile'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      instanceState: pulumi.decodeOptional(
        map['instanceState'],
        pulumi.decodeString,
      ),
      instanceTags: pulumi.decodeOptional(
        map['instanceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      instanceType: pulumi.decodeOptional(
        map['instanceType'],
        pulumi.decodeString,
      ),
      ipv6Addresses: pulumi.decodeOptional(
        map['ipv6Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keyName: pulumi.decodeOptional(map['keyName'], pulumi.decodeString),
      launchTime: pulumi.decodeOptional(map['launchTime'], pulumi.decodeString),
      maintenanceOptions: pulumi.decodeOptional(
        map['maintenanceOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceMaintenanceOption.fromMap,
        ),
      ),
      metadataOptions: pulumi.decodeOptional(
        map['metadataOptions'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceMetadataOption.fromMap),
      ),
      monitoring: pulumi.decodeOptional(map['monitoring'], pulumi.decodeBool),
      networkInterfaceId: pulumi.decodeOptional(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      outpostArn: pulumi.decodeOptional(map['outpostArn'], pulumi.decodeString),
      passwordData: pulumi.decodeOptional(
        map['passwordData'],
        pulumi.decodeString,
      ),
      placementGroup: pulumi.decodeOptional(
        map['placementGroup'],
        pulumi.decodeString,
      ),
      placementGroupId: pulumi.decodeOptional(
        map['placementGroupId'],
        pulumi.decodeString,
      ),
      placementPartitionNumber: pulumi.decodeOptional(
        map['placementPartitionNumber'],
        pulumi.decodeInt,
      ),
      privateDns: pulumi.decodeOptional(map['privateDns'], pulumi.decodeString),
      privateDnsNameOptions: pulumi.decodeOptional(
        map['privateDnsNameOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstancePrivateDnsNameOption.fromMap,
        ),
      ),
      privateIp: pulumi.decodeOptional(map['privateIp'], pulumi.decodeString),
      publicDns: pulumi.decodeOptional(map['publicDns'], pulumi.decodeString),
      publicIp: pulumi.decodeOptional(map['publicIp'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rootBlockDevices: pulumi.decodeOptional(
        map['rootBlockDevices'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceRootBlockDevice.fromMap),
      ),
      secondaryPrivateIps: pulumi.decodeOptional(
        map['secondaryPrivateIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityGroups: pulumi.decodeOptional(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceDestCheck: pulumi.decodeOptional(
        map['sourceDestCheck'],
        pulumi.decodeBool,
      ),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenancy: pulumi.decodeOptional(map['tenancy'], pulumi.decodeString),
      userData: pulumi.decodeOptional(map['userData'], pulumi.decodeString),
      userDataBase64: pulumi.decodeOptional(
        map['userDataBase64'],
        pulumi.decodeString,
      ),
      vpcSecurityGroupIds: pulumi.decodeOptional(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
