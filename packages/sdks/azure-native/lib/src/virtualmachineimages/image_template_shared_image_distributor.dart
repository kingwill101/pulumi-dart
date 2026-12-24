import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribute_versioner_latest.dart';
import 'distribute_versioner_source.dart';
import 'target_region.dart';

/// Distribute via Azure Compute Gallery.
class ImageTemplateSharedImageDistributor {
  /// Tags that will be applied to the artifact once it has been created/updated by the distributor.
  final pulumi.Input<Map<String, String>?>? artifactTags;

  /// Flag that indicates whether created image version should be excluded from latest. Omit to use the default (false).
  final pulumi.Input<bool?>? excludeFromLatest;

  /// Resource Id of the Azure Compute Gallery image
  final pulumi.Input<String> galleryImageId;

  /// [Deprecated] A list of regions that the image will be replicated to. This list can be specified only if targetRegions is not specified. This field is deprecated - use targetRegions instead.
  final pulumi.Input<List<String>?>? replicationRegions;

  /// The name to be used for the associated RunOutput.
  final pulumi.Input<String> runOutputName;

  /// [Deprecated] Storage account type to be used to store the shared image. Omit to use the default (Standard_LRS). This field can be specified only if replicationRegions is specified. This field is deprecated - use targetRegions instead.
  final pulumi.Input<dynamic>? storageAccountType;

  /// The target regions where the distributed Image Version is going to be replicated to. This object supersedes replicationRegions and can be specified only if replicationRegions is not specified.
  final pulumi.Input<List<TargetRegion>?>? targetRegions;

  /// Type of distribution.
  /// Expected value is 'SharedImage'.
  final pulumi.Input<String> type;

  /// Describes how to generate new x.y.z version number for distribution.
  final pulumi.Input<dynamic>? versioning;

  /// Creates a new [ImageTemplateSharedImageDistributor].
  /// [artifactTags] Tags that will be applied to the artifact once it has been created/updated by the distributor.
  /// [excludeFromLatest] Flag that indicates whether created image version should be excluded from latest. Omit to use the default (false).
  /// [galleryImageId] Resource Id of the Azure Compute Gallery image
  /// [replicationRegions] [Deprecated] A list of regions that the image will be replicated to. This list can be specified only if targetRegions is not specified. This field is deprecated - use targetRegions instead.
  /// [runOutputName] The name to be used for the associated RunOutput.
  /// [storageAccountType] [Deprecated] Storage account type to be used to store the shared image. Omit to use the default (Standard_LRS). This field can be specified only if replicationRegions is specified. This field is deprecated - use targetRegions instead.
  /// [targetRegions] The target regions where the distributed Image Version is going to be replicated to. This object supersedes replicationRegions and can be specified only if replicationRegions is not specified.
  /// [type] Type of distribution.
  /// [versioning] Describes how to generate new x.y.z version number for distribution.
  new({
    this.artifactTags,
    pulumi.Input<bool?>? excludeFromLatest,
    required this.galleryImageId,
    this.replicationRegions,
    required this.runOutputName,
    this.storageAccountType,
    this.targetRegions,
    required this.type,
    this.versioning,
  }) : excludeFromLatest = excludeFromLatest ?? pulumi.Input.fromValue(false);

  /// Typed view of [versioning].
  pulumi.Output<ImageTemplateSharedImageDistributorVersioningUnion?>?
  get versioningValue => switch (versioning) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        ImageTemplateSharedImageDistributorVersioningUnion?
      >(
        input,
        (value) => value == null
            ? null
            : ImageTemplateSharedImageDistributorVersioningUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactTags': ?artifactTags,
      'excludeFromLatest': ?excludeFromLatest,
      'galleryImageId': galleryImageId,
      'replicationRegions': ?replicationRegions,
      'runOutputName': runOutputName,
      'storageAccountType': ?storageAccountType,
      'targetRegions':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetRegion>,
            List<Map<String, dynamic>>
          >(
            targetRegions,
            (value) =>
                pulumi.Input.encodeList<TargetRegion, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'type': type,
      'versioning': ?versioning,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactTags: pulumi.decodeOptionalInput(
        map['artifactTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      excludeFromLatest: pulumi.decodeOptionalInput(
        map['excludeFromLatest'],
        pulumi.decodeBool,
      ),
      galleryImageId: pulumi.decodeInput(
        map['galleryImageId'],
        pulumi.decodeString,
      ),
      replicationRegions: pulumi.decodeOptionalInput(
        map['replicationRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      runOutputName: pulumi.decodeInput(
        map['runOutputName'],
        pulumi.decodeString,
      ),
      storageAccountType: pulumi.decodeOptionalInput(
        map['storageAccountType'],
        (value) => value,
      ),
      targetRegions: pulumi.decodeOptionalInput(
        map['targetRegions'],
        (value) => pulumi.decodeObjectList(value, TargetRegion.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      versioning: pulumi.decodeOptionalInput(
        map['versioning'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'scheme' wire property.
sealed class ImageTemplateSharedImageDistributorVersioningUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ImageTemplateSharedImageDistributorVersioningUnion item => item,
    DistributeVersionerLatest item =>
      ImageTemplateSharedImageDistributorVersioningUnionAsDistributeVersionerLatest(
        item,
      ),
    DistributeVersionerSource item =>
      ImageTemplateSharedImageDistributorVersioningUnionAsDistributeVersionerSource(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ImageTemplateSharedImageDistributorVersioningUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ImageTemplateSharedImageDistributorVersioningUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['scheme']) {
    'Latest' =>
      ImageTemplateSharedImageDistributorVersioningUnionAsDistributeVersionerLatest(
        DistributeVersionerLatest.fromMap(map),
      ),
    'Source' =>
      ImageTemplateSharedImageDistributorVersioningUnionAsDistributeVersionerSource(
        DistributeVersionerSource.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ImageTemplateSharedImageDistributorVersioningUnion discriminator',
    ),
  };
}

final class const ImageTemplateSharedImageDistributorVersioningUnionAsDistributeVersionerLatest(
  final DistributeVersionerLatest value,
) extends ImageTemplateSharedImageDistributorVersioningUnion {
  @override
  Map<String, dynamic> toMap() => {'scheme': 'Latest', ...value.toMap()};
}

final class const ImageTemplateSharedImageDistributorVersioningUnionAsDistributeVersionerSource(
  final DistributeVersionerSource value,
) extends ImageTemplateSharedImageDistributorVersioningUnion {
  @override
  Map<String, dynamic> toMap() => {'scheme': 'Source', ...value.toMap()};
}
