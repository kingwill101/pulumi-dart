// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_cache_data_repository_association.dart';
import 'file_cache_lustre_configuration.dart';

/// Input properties used for looking up and filtering FileCache resources.
class const FileCacheState({
  /// ARN of the cache.
  final pulumi.Input<String?>? arn,

  /// Whether to copy tags for the cache to data repository associations. Defaults to `false`.
  final pulumi.Input<bool?>? copyTagsToDataRepositoryAssociations,

  /// IDs of data repository associations that are associated with the cache.
  final pulumi.Input<List<String>?>? dataRepositoryAssociationIds,

  /// Configurations for up to 8 data repository associations (DRAs) to create during cache creation. All configurations must be of the same data repository type, either all S3 or all NFS. Maximum of 8. See `dataRepositoryAssociation` Block below.
  final pulumi.Input<List<FileCacheDataRepositoryAssociation>?>?
  dataRepositoryAssociations,

  /// DNS name for the cache.
  final pulumi.Input<String?>? dnsName,

  /// System-generated, unique ID of the cache.
  final pulumi.Input<String?>? fileCacheId,

  /// Type of cache to create. The only supported value is `LUSTRE`.
  final pulumi.Input<String?>? fileCacheType,

  /// Version for the type of cache to create. The only supported value is `2.12`.
  final pulumi.Input<String?>? fileCacheTypeVersion,

  /// ID of the KMS key to use for encrypting data on the cache. Defaults to the Amazon FSx-managed KMS key for your account.
  final pulumi.Input<String?>? kmsKeyId,

  /// Configuration for the Lustre cache. Required when `fileCacheType` is `LUSTRE`. See `lustreConfiguration` Block below.
  final pulumi.Input<List<FileCacheLustreConfiguration>?>? lustreConfigurations,

  /// IDs of the network interfaces.
  final pulumi.Input<List<String>?>? networkInterfaceIds,

  /// AWS account that created the cache.
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// IDs of the security groups to apply to all network interfaces created for cache access.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// Storage capacity of the cache in gibibytes (GiB). Valid values are `1200` GiB, `2400` GiB, and increments of `2400` GiB.
  final pulumi.Input<int?>? storageCapacity,

  /// Subnet IDs that the cache is accessible from. You can specify only one subnet ID.
  final pulumi.Input<List<String>?>? subnetIds,

  /// Map of tags to assign to the file cache. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ID of your VPC.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'copyTagsToDataRepositoryAssociations':
          ?copyTagsToDataRepositoryAssociations,
      'dataRepositoryAssociationIds': ?dataRepositoryAssociationIds,
      'dataRepositoryAssociations':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileCacheDataRepositoryAssociation>,
            List<Map<String, dynamic>>
          >(
            dataRepositoryAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  FileCacheDataRepositoryAssociation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dnsName': ?dnsName,
      'fileCacheId': ?fileCacheId,
      'fileCacheType': ?fileCacheType,
      'fileCacheTypeVersion': ?fileCacheTypeVersion,
      'kmsKeyId': ?kmsKeyId,
      'lustreConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileCacheLustreConfiguration>,
            List<Map<String, dynamic>>
          >(
            lustreConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  FileCacheLustreConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkInterfaceIds': ?networkInterfaceIds,
      'ownerId': ?ownerId,
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'storageCapacity': ?storageCapacity,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      copyTagsToDataRepositoryAssociations: pulumi.decodeOptionalInput(
        map['copyTagsToDataRepositoryAssociations'],
        pulumi.decodeBool,
      ),
      dataRepositoryAssociationIds: pulumi.decodeOptionalInput(
        map['dataRepositoryAssociationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataRepositoryAssociations: pulumi.decodeOptionalInput(
        map['dataRepositoryAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          FileCacheDataRepositoryAssociation.fromMap,
        ),
      ),
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      fileCacheId: pulumi.decodeOptionalInput(
        map['fileCacheId'],
        pulumi.decodeString,
      ),
      fileCacheType: pulumi.decodeOptionalInput(
        map['fileCacheType'],
        pulumi.decodeString,
      ),
      fileCacheTypeVersion: pulumi.decodeOptionalInput(
        map['fileCacheTypeVersion'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      lustreConfigurations: pulumi.decodeOptionalInput(
        map['lustreConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          FileCacheLustreConfiguration.fromMap,
        ),
      ),
      networkInterfaceIds: pulumi.decodeOptionalInput(
        map['networkInterfaceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageCapacity: pulumi.decodeOptionalInput(
        map['storageCapacity'],
        pulumi.decodeInt,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
