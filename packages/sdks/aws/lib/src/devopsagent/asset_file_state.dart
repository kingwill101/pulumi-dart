// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asset_file_content.dart';

/// Input properties used for looking up and filtering AssetFile resources.
class const AssetFileState({
  /// Identifier of the Agent Space containing the asset. Changing this value requires replacement.
  final pulumi.Input<String?>? agentSpaceId,

  /// Identifier of the asset containing the file. Changing this value requires replacement.
  final pulumi.Input<String?>? assetId,

  /// File content. Exactly one block is required. See `content` Block below.
  final pulumi.Input<AssetFileContent?>? content,

  /// Creation timestamp in RFC 3339 format.
  final pulumi.Input<String?>? createdAt,

  /// JSON document describing the file. Updates replace supplied top-level fields and retain omitted fields in AWS; removing a field from this document does not delete it from AWS.
  final pulumi.Input<String?>? metadata,

  /// Full JSON metadata returned by AWS, including retained fields and service-provided defaults.
  final pulumi.Input<String?>? metadataActual,

  /// Path of the file within the asset. Changing this value requires replacement.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? path,

  /// Region where this resource will be managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Last update timestamp in RFC 3339 format.
  final pulumi.Input<String?>? updatedAt,

  /// Asset version the file belongs to.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentSpaceId': ?agentSpaceId,
      'assetId': ?assetId,
      'content':
          ?pulumi.Input.mapOptionalInputValue<
            AssetFileContent,
            Map<String, dynamic>
          >(content, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'metadata': ?metadata,
      'metadataActual': ?metadataActual,
      'path': ?path,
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
      content: pulumi.decodeOptionalObjectInput(
        map['content'],
        AssetFileContent.fromMap,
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
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
