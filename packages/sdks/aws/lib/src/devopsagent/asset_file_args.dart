// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'asset_file_content.dart';

/// {@template pulumi_devopsagent_asset_file_asset_file_args_doc}
/// The set of arguments for AssetFile.
/// {@endtemplate}
/// {@macro pulumi_devopsagent_asset_file_asset_file_args_doc}
class AssetFileArgs {
  /// Identifier of the Agent Space containing the asset. Changing this value requires replacement.
  final pulumi.Input<String> agentSpaceId;
  /// Identifier of the asset containing the file. Changing this value requires replacement.
  final pulumi.Input<String> assetId;
  /// File content. Exactly one block is required. See `content` Block below.
  final pulumi.Input<AssetFileContent> content;
  /// JSON document describing the file. Updates replace supplied top-level fields and retain omitted fields in AWS; removing a field from this document does not delete it from AWS.
  final pulumi.Input<String?>? metadata;
  /// Path of the file within the asset. Changing this value requires replacement.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String> path;
  /// Region where this resource will be managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;

  /// Creates a new [AssetFileArgs].
  /// [agentSpaceId] Identifier of the Agent Space containing the asset. Changing this value requires replacement.
  /// [assetId] Identifier of the asset containing the file. Changing this value requires replacement.
  /// [content] File content. Exactly one block is required. See `content` Block below.
  /// [metadata] JSON document describing the file. Updates replace supplied top-level fields and retain omitted fields in AWS; removing a field from this document does not delete it from AWS.
  /// [path] Path of the file within the asset. Changing this value requires replacement.
  /// [region] Region where this resource will be managed. Defaults to the Region set in the provider configuration.
  const AssetFileArgs({
    required this.agentSpaceId,
    required this.assetId,
    required this.content,
    this.metadata,
    required this.path,
    this.region,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentSpaceId': agentSpaceId,
      'assetId': assetId,
      'content': pulumi.Input.mapInputValue<AssetFileContent, Map<String, dynamic>>(content, (value) => value.toMap()),
      'metadata': ?metadata,
      'path': path,
      'region': ?region,
    };
  }

  factory AssetFileArgs.fromMap(Map<String, dynamic> map) {
    return AssetFileArgs(
      agentSpaceId: pulumi.Input.fromValue(map['agentSpaceId'] as String),
      assetId: pulumi.Input.fromValue(map['assetId'] as String),
      content: pulumi.Input.fromValue(AssetFileContent.fromMap((map['content']! as Map).cast<String, dynamic>())),
      metadata: (() { final guardedValue = map['metadata']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      path: pulumi.Input.fromValue(map['path'] as String),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
