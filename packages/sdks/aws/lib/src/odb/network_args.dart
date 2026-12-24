// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_timeouts.dart';

/// {@template pulumi_odb_network_network_args_doc}
/// The set of arguments for Network.
/// {@endtemplate}
/// {@macro pulumi_odb_network_network_args_doc}
class const NetworkArgs({
  /// Name of the Availability Zone (AZ) where the odb network is located. Changing this will force terraform to create new resource. Make sure `availabilityZone` maps correctly with `availabilityZoneId`.
  final pulumi.Input<String?>? availabilityZone,

  /// AZ ID of the AZ where the ODB network is located. Changing this will force terraform to create new resource.
  required final pulumi.Input<String> availabilityZoneId,

  /// CIDR range of the backup subnet for the ODB network. Changing this will force terraform to create new resource.
  required final pulumi.Input<String> backupSubnetCidr,

  /// CIDR notation for the network resource. Changing this will force terraform to create new resource.
  required final pulumi.Input<String> clientSubnetCidr,

  /// List of regions enabled for cross-region restore in the ODB network.
  final pulumi.Input<List<String>?>? crossRegionS3RestoreSourcesAccesses,

  /// Name of the custom domain that the network is located. `customDomainName` and `defaultDnsPrefix` both can't be given. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? customDomainName,

  /// Default DNS prefix for the network resource. Changing this will force terraform to create new resource.
  final pulumi.Input<String?>? defaultDnsPrefix,

  /// If set to true deletes associated OCI resources. Default false.
  final pulumi.Input<bool?>? deleteAssociatedResources,

  /// User-friendly name for the odb network. Changing this will force terraform to create a new resource.
  required final pulumi.Input<String> displayName,

  /// Configuration for KMS access from the ODB network.
  final pulumi.Input<String?>? kmsAccess,

  /// Endpoint policy for KMS access from the ODB network.
  final pulumi.Input<String?>? kmsPolicyDocument,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration for Amazon S3 access from the ODB network.
  required final pulumi.Input<String> s3Access,

  /// Endpoint policy for Amazon S3 access from the ODB network.
  final pulumi.Input<String?>? s3PolicyDocument,

  /// Configuration for STS access from the ODB network.
  final pulumi.Input<String?>? stsAccess,

  /// Endpoint policy for STS access from the ODB network.
  final pulumi.Input<String?>? stsPolicyDocument,

  /// Map of tags to assign to the exadata infrastructure. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<NetworkTimeouts?>? timeouts,

  /// Configuration for Zero-ETL access from the ODB network.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> zeroEtlAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': availabilityZoneId,
      'backupSubnetCidr': backupSubnetCidr,
      'clientSubnetCidr': clientSubnetCidr,
      'crossRegionS3RestoreSourcesAccesses':
          ?crossRegionS3RestoreSourcesAccesses,
      'customDomainName': ?customDomainName,
      'defaultDnsPrefix': ?defaultDnsPrefix,
      'deleteAssociatedResources': ?deleteAssociatedResources,
      'displayName': displayName,
      'kmsAccess': ?kmsAccess,
      'kmsPolicyDocument': ?kmsPolicyDocument,
      'region': ?region,
      's3Access': s3Access,
      's3PolicyDocument': ?s3PolicyDocument,
      'stsAccess': ?stsAccess,
      'stsPolicyDocument': ?stsPolicyDocument,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'zeroEtlAccess': zeroEtlAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeInput(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      backupSubnetCidr: pulumi.decodeInput(
        map['backupSubnetCidr'],
        pulumi.decodeString,
      ),
      clientSubnetCidr: pulumi.decodeInput(
        map['clientSubnetCidr'],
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
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      kmsAccess: pulumi.decodeOptionalInput(
        map['kmsAccess'],
        pulumi.decodeString,
      ),
      kmsPolicyDocument: pulumi.decodeOptionalInput(
        map['kmsPolicyDocument'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3Access: pulumi.decodeInput(map['s3Access'], pulumi.decodeString),
      s3PolicyDocument: pulumi.decodeOptionalInput(
        map['s3PolicyDocument'],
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
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        NetworkTimeouts.fromMap,
      ),
      zeroEtlAccess: pulumi.decodeInput(
        map['zeroEtlAccess'],
        pulumi.decodeString,
      ),
    );
  }
}
