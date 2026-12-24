// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_cache_data_repository_association.dart';
import 'file_cache_lustre_configuration.dart';

/// {@template pulumi_fsx_file_cache_file_cache_args_doc}
/// The set of arguments for FileCache.
/// {@endtemplate}
/// {@macro pulumi_fsx_file_cache_file_cache_args_doc}
class const FileCacheArgs({
  /// Whether to copy tags for the cache to data repository associations. Defaults to `false`.
  final pulumi.Input<bool?>? copyTagsToDataRepositoryAssociations,

  /// Configurations for up to 8 data repository associations (DRAs) to create during cache creation. All configurations must be of the same data repository type, either all S3 or all NFS. Maximum of 8. See `dataRepositoryAssociation` Block below.
  final pulumi.Input<List<FileCacheDataRepositoryAssociation>?>?
  dataRepositoryAssociations,

  /// Type of cache to create. The only supported value is `LUSTRE`.
  required final pulumi.Input<String> fileCacheType,

  /// Version for the type of cache to create. The only supported value is `2.12`.
  required final pulumi.Input<String> fileCacheTypeVersion,

  /// ID of the KMS key to use for encrypting data on the cache. Defaults to the Amazon FSx-managed KMS key for your account.
  final pulumi.Input<String?>? kmsKeyId,

  /// Configuration for the Lustre cache. Required when `fileCacheType` is `LUSTRE`. See `lustreConfiguration` Block below.
  final pulumi.Input<List<FileCacheLustreConfiguration>?>? lustreConfigurations,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// IDs of the security groups to apply to all network interfaces created for cache access.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// Storage capacity of the cache in gibibytes (GiB). Valid values are `1200` GiB, `2400` GiB, and increments of `2400` GiB.
  required final pulumi.Input<int> storageCapacity,

  /// Subnet IDs that the cache is accessible from. You can specify only one subnet ID.
  required final pulumi.Input<List<String>> subnetIds,

  /// Map of tags to assign to the file cache. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyTagsToDataRepositoryAssociations':
          ?copyTagsToDataRepositoryAssociations,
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
      'fileCacheType': fileCacheType,
      'fileCacheTypeVersion': fileCacheTypeVersion,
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
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'storageCapacity': storageCapacity,
      'subnetIds': subnetIds,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyTagsToDataRepositoryAssociations: pulumi.decodeOptionalInput(
        map['copyTagsToDataRepositoryAssociations'],
        pulumi.decodeBool,
      ),
      dataRepositoryAssociations: pulumi.decodeOptionalInput(
        map['dataRepositoryAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          FileCacheDataRepositoryAssociation.fromMap,
        ),
      ),
      fileCacheType: pulumi.decodeInput(
        map['fileCacheType'],
        pulumi.decodeString,
      ),
      fileCacheTypeVersion: pulumi.decodeInput(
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
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageCapacity: pulumi.decodeInput(
        map['storageCapacity'],
        pulumi.decodeInt,
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
