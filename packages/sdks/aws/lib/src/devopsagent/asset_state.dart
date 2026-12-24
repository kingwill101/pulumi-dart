// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asset_content.dart';

/// Input properties used for looking up and filtering Asset resources.
class const AssetState({
  /// Identifier of the Agent Space containing the asset. Changing this value requires replacement.
  final pulumi.Input<String?>? agentSpaceId,

  /// Identifier of the asset.
  final pulumi.Input<String?>? assetId,

  /// Type of asset. Changing this value requires replacement. See [Managing assets](https://docs.aws.amazon.com/devopsagent/latest/userguide/about-aws-devops-agent-managing-assets.html) for supported types and their metadata requirements.
  final pulumi.Input<String?>? assetType,

  /// Content to upload. Exactly one block is required. See `content` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<AssetContent?>? content,

  /// Creation timestamp in RFC 3339 format.
  final pulumi.Input<String?>? createdAt,

  /// JSON document describing the asset. Required metadata fields depend on `assetType`. Updates replace supplied top-level fields and retain omitted fields in AWS; removing a field from this document does not delete it from AWS. Changes to metadata alone do not re-upload content.
  final pulumi.Input<String?>? metadata,

  /// Full JSON metadata returned by AWS, including retained fields and service-provided defaults.
  final pulumi.Input<String?>? metadataActual,

  /// Region where this resource will be managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Last update timestamp in RFC 3339 format.
  final pulumi.Input<String?>? updatedAt,

  /// Current asset version.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentSpaceId': ?agentSpaceId,
      'assetId': ?assetId,
      'assetType': ?assetType,
      'content':
          ?pulumi.Input.mapOptionalInputValue<
            AssetContent,
            Map<String, dynamic>
          >(content, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'metadata': ?metadata,
      'metadataActual': ?metadataActual,
      'region': ?region,
      'updatedAt': ?updatedAt,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentSpaceId: pulumi.decodeOptionalInput(
        map['agentSpaceId'],
        pulumi.decodeString,
      ),
      assetId: pulumi.decodeOptionalInput(map['assetId'], pulumi.decodeString),
      assetType: pulumi.decodeOptionalInput(
        map['assetType'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalObjectInput(
        map['content'],
        AssetContent.fromMap,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      metadataActual: pulumi.decodeOptionalInput(
        map['metadataActual'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
