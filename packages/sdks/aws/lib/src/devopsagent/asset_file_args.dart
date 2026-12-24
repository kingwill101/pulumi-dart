// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asset_file_content.dart';

/// {@template pulumi_devopsagent_asset_file_asset_file_args_doc}
/// The set of arguments for AssetFile.
/// {@endtemplate}
/// {@macro pulumi_devopsagent_asset_file_asset_file_args_doc}
class const AssetFileArgs({
  /// Identifier of the Agent Space containing the asset. Changing this value requires replacement.
  required final pulumi.Input<String> agentSpaceId,

  /// Identifier of the asset containing the file. Changing this value requires replacement.
  required final pulumi.Input<String> assetId,

  /// File content. Exactly one block is required. See `content` Block below.
  required final pulumi.Input<AssetFileContent> content,

  /// JSON document describing the file. Updates replace supplied top-level fields and retain omitted fields in AWS; removing a field from this document does not delete it from AWS.
  final pulumi.Input<String?>? metadata,

  /// Path of the file within the asset. Changing this value requires replacement.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> path,

  /// Region where this resource will be managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentSpaceId': agentSpaceId,
      'assetId': assetId,
      'content':
          pulumi.Input.mapInputValue<AssetFileContent, Map<String, dynamic>>(
            content,
            (value) => value.toMap(),
          ),
      'metadata': ?metadata,
      'path': path,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentSpaceId: pulumi.decodeInput(
        map['agentSpaceId'],
        pulumi.decodeString,
      ),
      assetId: pulumi.decodeInput(map['assetId'], pulumi.decodeString),
      content: pulumi.decodeObjectInput(
        map['content'],
        AssetFileContent.fromMap,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
