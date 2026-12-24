// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_managed_service.dart';
import 'network_oci_dns_forwarding_config.dart';
import 'network_timeouts.dart';

/// Input properties used for looking up and filtering Network resources.
class const NetworkState({
  /// ARN of the odb network resource.
  final pulumi.Input<String?>? arn,

  /// Name of the Availability Zone (AZ) where the odb network is located. Changing this will force terraform to create new resource. Make sure `availabilityZone` maps correctly with `availabilityZoneId`.
  final pulumi.Input<String?>? availabilityZone,

  /// AZ ID of the AZ where the ODB network is located. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? availabilityZoneId,

  /// CIDR range of the backup subnet for the ODB network. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? backupSubnetCidr,

  /// CIDR notation for the network resource. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? clientSubnetCidr,

  /// Date and time when the ODB network was created.
  final pulumi.Input<String?>? createdAt,

  /// List of regions enabled for cross-region restore in the ODB network.
  final pulumi.Input<List<String>?>? crossRegionS3RestoreSourcesAccesses,

  /// Name of the custom domain that the network is located. `customDomainName` and `defaultDnsPrefix` both can't be given. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? customDomainName,

  /// Default DNS prefix for the network resource. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? defaultDnsPrefix,

  /// If set to true deletes associated OCI resources. Default false.
  final pulumi.Input<bool?>? deleteAssociatedResources,

  /// User-friendly name for the odb network. Changing this will force terraform to create a new resource.
  final pulumi.Input<String?>? displayName,

  /// List of EC2 placement group IDs associated with the ODB network.
  final pulumi.Input<List<String>?>? ec2PlacementGroupIds,

  /// Configuration for KMS access from the ODB network.
  final pulumi.Input<String?>? kmsAccess,

  /// Endpoint policy for KMS access from the ODB network.
  final pulumi.Input<String?>? kmsPolicyDocument,

  /// Managed services configuration for the ODB network. See `managedServices` Block below.
  final pulumi.Input<List<NetworkManagedService>?>? managedServices,

  /// DNS resolver endpoints in OCI for forwarding DNS queries for the `ociPrivateZone` domain. See `ociDnsForwardingConfigs` Block below.
  final pulumi.Input<List<NetworkOciDnsForwardingConfig>?>?
  ociDnsForwardingConfigs,

  /// Unique identifier of the OCI network anchor for the ODB network.
  final pulumi.Input<String?>? ociNetworkAnchorId,

  /// URL of the OCI network anchor for the ODB network.
  final pulumi.Input<String?>? ociNetworkAnchorUrl,

  /// Name of the OCI resource anchor for the ODB network.
  final pulumi.Input<String?>? ociResourceAnchorName,

  /// Unique identifier Oracle Cloud ID (OCID) of the OCI VCN for the ODB network.
  final pulumi.Input<String?>? ociVcnId,

  /// URL of the OCI VCN for the ODB network.
  final pulumi.Input<String?>? ociVcnUrl,

  /// List of CIDR ranges from the peered VPC that are allowed access to the ODB network. See the [ODB network peering documentation](https://docs.aws.amazon.com/odb/latest/UserGuide/network-peering.html) for more information.
  final pulumi.Input<List<String>?>? peeredCidrs,

  /// Amount of progress made on the current operation on the ODB network, expressed as a percentage.
  final pulumi.Input<double?>? percentProgress,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration for Amazon S3 access from the ODB network.
  final pulumi.Input<String?>? s3Access,

  /// Endpoint policy for Amazon S3 access from the ODB network.
  final pulumi.Input<String?>? s3PolicyDocument,

  /// Status of the Zero-ETL access.
  final pulumi.Input<String?>? status,

  /// Additional information about the current status of the ODB network.
  final pulumi.Input<String?>? statusReason,

  /// Configuration for STS access from the ODB network.
  final pulumi.Input<String?>? stsAccess,

  /// Endpoint policy for STS access from the ODB network.
  final pulumi.Input<String?>? stsPolicyDocument,

  /// Map of tags to assign to the exadata infrastructure. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<NetworkTimeouts?>? timeouts,

  /// Configuration for Zero-ETL access from the ODB network.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? zeroEtlAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'backupSubnetCidr': ?backupSubnetCidr,
      'clientSubnetCidr': ?clientSubnetCidr,
      'createdAt': ?createdAt,
      'crossRegionS3RestoreSourcesAccesses':
          ?crossRegionS3RestoreSourcesAccesses,
      'customDomainName': ?customDomainName,
      'defaultDnsPrefix': ?defaultDnsPrefix,
      'deleteAssociatedResources': ?deleteAssociatedResources,
      'displayName': ?displayName,
      'ec2PlacementGroupIds': ?ec2PlacementGroupIds,
      'kmsAccess': ?kmsAccess,
      'kmsPolicyDocument': ?kmsPolicyDocument,
      'managedServices':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkManagedService>,
            List<Map<String, dynamic>>
          >(
            managedServices,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkManagedService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ociDnsForwardingConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkOciDnsForwardingConfig>,
            List<Map<String, dynamic>>
          >(
            ociDnsForwardingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkOciDnsForwardingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ociNetworkAnchorId': ?ociNetworkAnchorId,
      'ociNetworkAnchorUrl': ?ociNetworkAnchorUrl,
      'ociResourceAnchorName': ?ociResourceAnchorName,
      'ociVcnId': ?ociVcnId,
      'ociVcnUrl': ?ociVcnUrl,
      'peeredCidrs': ?peeredCidrs,
      'percentProgress': ?percentProgress,
      'region': ?region,
      's3Access': ?s3Access,
      's3PolicyDocument': ?s3PolicyDocument,
      'status': ?status,
      'statusReason': ?statusReason,
      'stsAccess': ?stsAccess,
      'stsPolicyDocument': ?stsPolicyDocument,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'zeroEtlAccess': ?zeroEtlAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptionalInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      backupSubnetCidr: pulumi.decodeOptionalInput(
        map['backupSubnetCidr'],
        pulumi.decodeString,
      ),
      clientSubnetCidr: pulumi.decodeOptionalInput(
        map['clientSubnetCidr'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      crossRegionS3RestoreSourcesAccesses: pulumi.decodeOptionalInput(
        map['crossRegionS3RestoreSourcesAccesses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customDomainName: pulumi.decodeOptionalInput(
        map['customDomainName'],
        pulumi.decodeString,
      ),
      defaultDnsPrefix: pulumi.decodeOptionalInput(
        map['defaultDnsPrefix'],
        pulumi.decodeString,
      ),
      deleteAssociatedResources: pulumi.decodeOptionalInput(
        map['deleteAssociatedResources'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      ec2PlacementGroupIds: pulumi.decodeOptionalInput(
        map['ec2PlacementGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kmsAccess: pulumi.decodeOptionalInput(
        map['kmsAccess'],
        pulumi.decodeString,
      ),
      kmsPolicyDocument: pulumi.decodeOptionalInput(
        map['kmsPolicyDocument'],
        pulumi.decodeString,
      ),
      managedServices: pulumi.decodeOptionalInput(
        map['managedServices'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkManagedService.fromMap),
      ),
      ociDnsForwardingConfigs: pulumi.decodeOptionalInput(
        map['ociDnsForwardingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkOciDnsForwardingConfig.fromMap,
        ),
      ),
      ociNetworkAnchorId: pulumi.decodeOptionalInput(
        map['ociNetworkAnchorId'],
        pulumi.decodeString,
      ),
      ociNetworkAnchorUrl: pulumi.decodeOptionalInput(
        map['ociNetworkAnchorUrl'],
        pulumi.decodeString,
      ),
      ociResourceAnchorName: pulumi.decodeOptionalInput(
        map['ociResourceAnchorName'],
        pulumi.decodeString,
      ),
      ociVcnId: pulumi.decodeOptionalInput(
        map['ociVcnId'],
        pulumi.decodeString,
      ),
      ociVcnUrl: pulumi.decodeOptionalInput(
        map['ociVcnUrl'],
        pulumi.decodeString,
      ),
      peeredCidrs: pulumi.decodeOptionalInput(
        map['peeredCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      percentProgress: pulumi.decodeOptionalInput(
        map['percentProgress'],
        pulumi.decodeNumber,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3Access: pulumi.decodeOptionalInput(
        map['s3Access'],
        pulumi.decodeString,
      ),
      s3PolicyDocument: pulumi.decodeOptionalInput(
        map['s3PolicyDocument'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptionalInput(
        map['statusReason'],
        pulumi.decodeString,
      ),
      stsAccess: pulumi.decodeOptionalInput(
        map['stsAccess'],
        pulumi.decodeString,
      ),
      stsPolicyDocument: pulumi.decodeOptionalInput(
        map['stsPolicyDocument'],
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
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        NetworkTimeouts.fromMap,
      ),
      zeroEtlAccess: pulumi.decodeOptionalInput(
        map['zeroEtlAccess'],
        pulumi.decodeString,
      ),
    );
  }
}
