// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'revision_assets_asset.dart';
import 'revision_assets_timeouts.dart';

/// {@template pulumi_dataexchange_revision_assets_revision_assets_args_doc}
/// The set of arguments for RevisionAssets.
/// {@endtemplate}
/// {@macro pulumi_dataexchange_revision_assets_revision_assets_args_doc}
class const RevisionAssetsArgs({
  /// A block to define the asset associated with the revision. See Asset for more details.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<RevisionAssetsAsset>?>? assets,

  /// A comment for the revision. Maximum length is 16,348 characters.
  final pulumi.Input<String?>? comment,

  /// Unique identifier for the data set associated with the revision.
  required final pulumi.Input<String> dataSetId,
  final pulumi.Input<bool?>? finalized,
  final pulumi.Input<bool?>? forceDestroy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<RevisionAssetsTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'dataSetId': dataSetId,
      'finalized': ?finalized,
      'forceDestroy': ?forceDestroy,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            RevisionAssetsTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assets: pulumi.decodeOptionalInput(
        map['assets'],
        (value) => pulumi.decodeObjectList(value, RevisionAssetsAsset.fromMap),
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      dataSetId: pulumi.decodeInput(map['dataSetId'], pulumi.decodeString),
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
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        RevisionAssetsTimeouts.fromMap,
      ),
    );
  }
}
