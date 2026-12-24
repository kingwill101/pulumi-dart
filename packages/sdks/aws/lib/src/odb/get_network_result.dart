// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_managed_service.dart';
import 'get_network_oci_dns_forwarding_config.dart';

/// Result data returned by getNetwork.
class const GetNetworkResult({
  /// ARN of the odb network resource.
  final String? arn,

  /// Availability zone where the ODB network is located.
  final String? availabilityZone,

  /// AZ ID of the AZ where the ODB network is located.
  final String? availabilityZoneId,

  /// CIDR range of the backup subnet for the ODB network.
  final String? backupSubnetCidr,

  /// CIDR notation for the network resource.
  final String? clientSubnetCidr,

  /// Date and time when the ODB network was created.
  final String? createdAt,

  /// Name of the custom domain that the network is located.
  final String? customDomainName,

  /// Default DNS prefix for the network resource.
  final String? defaultDnsPrefix,

  /// Display name for the network resource.
  final String? displayName,

  /// List of EC2 placement group IDs associated with the ODB network.
  final List<String>? ec2PlacementGroupIds,
  final String? id,

  /// Managed services configuration for the ODB network. See `managedServices` Block below.
  final List<GetNetworkManagedService>? managedServices,

  /// DNS resolver endpoint in OCI for forwarding DNS queries for the ociPrivateZone domain. See `ociDnsForwardingConfigs` Block below.
  final List<GetNetworkOciDnsForwardingConfig>? ociDnsForwardingConfigs,

  /// Unique identifier of the OCI network anchor for the ODB network.
  final String? ociNetworkAnchorId,

  /// URL of the OCI network anchor for the ODB network.
  final String? ociNetworkAnchorUrl,

  /// Name of the OCI resource anchor for the ODB network.
  final String? ociResourceAnchorName,

  /// Unique identifier Oracle Cloud ID (OCID) of the OCI VCN for the ODB network.
  final String? ociVcnId,

  /// URL of the OCI VCN for the ODB network.
  final String? ociVcnUrl,

  /// List of CIDR ranges from the peered VPC that are allowed access to the ODB network. Please refer odb network peering documentation.
  final List<String>? peeredCidrs,

  /// Amount of progress made on the current operation on the ODB network, expressed as a percentage.
  final double? percentProgress,

  /// Region enabled for cross-region S3 restore.
  final String? region,

  /// Status of the Zero-ETL access.
  final String? status,

  /// Additional information about the current status of the ODB network.
  final String? statusReason,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'backupSubnetCidr': ?backupSubnetCidr,
      'clientSubnetCidr': ?clientSubnetCidr,
      'createdAt': ?createdAt,
      'customDomainName': ?customDomainName,
      'defaultDnsPrefix': ?defaultDnsPrefix,
      'displayName': ?displayName,
      'ec2PlacementGroupIds': ?ec2PlacementGroupIds,
      'id': ?id,
      'managedServices': ?switch (managedServices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkManagedService,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ociDnsForwardingConfigs': ?switch (ociDnsForwardingConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkOciDnsForwardingConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ociNetworkAnchorId': ?ociNetworkAnchorId,
      'ociNetworkAnchorUrl': ?ociNetworkAnchorUrl,
      'ociResourceAnchorName': ?ociResourceAnchorName,
      'ociVcnId': ?ociVcnId,
      'ociVcnUrl': ?ociVcnUrl,
      'peeredCidrs': ?peeredCidrs,
      'percentProgress': ?percentProgress,
      'region': ?region,
      'status': ?status,
      'statusReason': ?statusReason,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptional(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      backupSubnetCidr: pulumi.decodeOptional(
        map['backupSubnetCidr'],
        pulumi.decodeString,
      ),
      clientSubnetCidr: pulumi.decodeOptional(
        map['clientSubnetCidr'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      customDomainName: pulumi.decodeOptional(
        map['customDomainName'],
        pulumi.decodeString,
      ),
      defaultDnsPrefix: pulumi.decodeOptional(
        map['defaultDnsPrefix'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      ec2PlacementGroupIds: pulumi.decodeOptional(
        map['ec2PlacementGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managedServices: pulumi.decodeOptional(
        map['managedServices'],
        (value) =>
            pulumi.decodeObjectList(value, GetNetworkManagedService.fromMap),
      ),
      ociDnsForwardingConfigs: pulumi.decodeOptional(
        map['ociDnsForwardingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkOciDnsForwardingConfig.fromMap,
        ),
      ),
      ociNetworkAnchorId: pulumi.decodeOptional(
        map['ociNetworkAnchorId'],
        pulumi.decodeString,
      ),
      ociNetworkAnchorUrl: pulumi.decodeOptional(
        map['ociNetworkAnchorUrl'],
        pulumi.decodeString,
      ),
      ociResourceAnchorName: pulumi.decodeOptional(
        map['ociResourceAnchorName'],
        pulumi.decodeString,
      ),
      ociVcnId: pulumi.decodeOptional(map['ociVcnId'], pulumi.decodeString),
      ociVcnUrl: pulumi.decodeOptional(map['ociVcnUrl'], pulumi.decodeString),
      peeredCidrs: pulumi.decodeOptional(
        map['peeredCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      percentProgress: pulumi.decodeOptional(
        map['percentProgress'],
        pulumi.decodeNumber,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptional(
        map['statusReason'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
