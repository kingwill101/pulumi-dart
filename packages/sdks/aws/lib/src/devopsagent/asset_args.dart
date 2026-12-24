// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asset_content.dart';

/// {@template pulumi_devopsagent_asset_asset_args_doc}
/// The set of arguments for Asset.
/// {@endtemplate}
/// {@macro pulumi_devopsagent_asset_asset_args_doc}
class const AssetArgs({
  /// Identifier of the Agent Space containing the asset. Changing this value requires replacement.
  required final pulumi.Input<String> agentSpaceId,

  /// Type of asset. Changing this value requires replacement. See [Managing assets](https://docs.aws.amazon.com/devopsagent/latest/userguide/about-aws-devops-agent-managing-assets.html) for supported types and their metadata requirements.
  required final pulumi.Input<String> assetType,

  /// Content to upload. Exactly one block is required. See `content` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<AssetContent> content,

  /// JSON document describing the asset. Required metadata fields depend on `assetType`. Updates replace supplied top-level fields and retain omitted fields in AWS; removing a field from this document does not delete it from AWS. Changes to metadata alone do not re-upload content.
  final pulumi.Input<String?>? metadata,

  /// Region where this resource will be managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentSpaceId': agentSpaceId,
      'assetType': assetType,
      'content': pulumi.Input.mapInputValue<AssetContent, Map<String, dynamic>>(
        content,
        (value) => value.toMap(),
      ),
      'metadata': ?metadata,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentSpaceId: pulumi.decodeInput(
        map['agentSpaceId'],
        pulumi.decodeString,
      ),
      assetType: pulumi.decodeInput(map['assetType'], pulumi.decodeString),
      content: pulumi.decodeObjectInput(map['content'], AssetContent.fromMap),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
