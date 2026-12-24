// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'revision_assets_asset.dart';
import 'revision_assets_timeouts.dart';

/// Input properties used for looking up and filtering RevisionAssets resources.
class const RevisionAssetsState({
  /// The ARN of the Data Exchange Revision Assets.
  final pulumi.Input<String?>? arn,

  /// A block to define the asset associated with the revision. See Asset for more details.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<RevisionAssetsAsset>?>? assets,

  /// A comment for the revision. Maximum length is 16,348 characters.
  final pulumi.Input<String?>? comment,

  /// The timestamp when the revision was created, in RFC3339 format.
  final pulumi.Input<String?>? createdAt,

  /// Unique identifier for the data set associated with the revision.
  final pulumi.Input<String?>? dataSetId,
  final pulumi.Input<bool?>? finalized,
  final pulumi.Input<bool?>? forceDestroy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<RevisionAssetsTimeouts?>? timeouts,

  /// The timestamp when the revision was last updated, in RFC3339 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'assets':
          ?pulumi.Input.mapOptionalInputValue<
            List<RevisionAssetsAsset>,
            List<Map<String, dynamic>>
          >(
            assets,
            (value) =>
                pulumi.Input.encodeList<
                  RevisionAssetsAsset,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'comment': ?comment,
      'createdAt': ?createdAt,
      'dataSetId': ?dataSetId,
      'finalized': ?finalized,
      'forceDestroy': ?forceDestroy,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            RevisionAssetsTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      assets: pulumi.decodeOptionalInput(
        map['assets'],
        (value) => pulumi.decodeObjectList(value, RevisionAssetsAsset.fromMap),
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dataSetId: pulumi.decodeOptionalInput(
        map['dataSetId'],
        pulumi.decodeString,
      ),
      finalized: pulumi.decodeOptionalInput(
        map['finalized'],
        pulumi.decodeBool,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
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
        RevisionAssetsTimeouts.fromMap,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
