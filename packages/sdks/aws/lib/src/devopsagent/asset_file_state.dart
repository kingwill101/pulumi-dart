// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'asset_file_content.dart';

/// Input properties used for looking up and filtering AssetFile resources.
class AssetFileState {
  /// Identifier of the Agent Space containing the asset. Changing this value requires replacement.
  final pulumi.Input<String?>? agentSpaceId;
  /// Identifier of the asset containing the file. Changing this value requires replacement.
  final pulumi.Input<String?>? assetId;
  /// File content. Exactly one block is required. See `content` Block below.
  final pulumi.Input<AssetFileContent?>? content;
  /// Creation timestamp in RFC 3339 format.
  final pulumi.Input<String?>? createdAt;
  /// JSON document describing the file. Updates replace supplied top-level fields and retain omitted fields in AWS; removing a field from this document does not delete it from AWS.
  final pulumi.Input<String?>? metadata;
  /// Full JSON metadata returned by AWS, including retained fields and service-provided defaults.
  final pulumi.Input<String?>? metadataActual;
  /// Path of the file within the asset. Changing this value requires replacement.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? path;
  /// Region where this resource will be managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Last update timestamp in RFC 3339 format.
  final pulumi.Input<String?>? updatedAt;
  /// Asset version the file belongs to.
  final pulumi.Input<int?>? version;

  /// Creates a new [AssetFileState].
  /// [agentSpaceId] Identifier of the Agent Space containing the asset. Changing this value requires replacement.
  /// [assetId] Identifier of the asset containing the file. Changing this value requires replacement.
  /// [content] File content. Exactly one block is required. See `content` Block below.
  /// [createdAt] Creation timestamp in RFC 3339 format.
  /// [metadata] JSON document describing the file. Updates replace supplied top-level fields and retain omitted fields in AWS; removing a field from this document does not delete it from AWS.
  /// [metadataActual] Full JSON metadata returned by AWS, including retained fields and service-provided defaults.
  /// [path] Path of the file within the asset. Changing this value requires replacement.
  /// [region] Region where this resource will be managed. Defaults to the Region set in the provider configuration.
  /// [updatedAt] Last update timestamp in RFC 3339 format.
  /// [version] Asset version the file belongs to.
  const AssetFileState({
    this.agentSpaceId,
    this.assetId,
    this.content,
    this.createdAt,
    this.metadata,
    this.metadataActual,
    this.path,
    this.region,
    this.updatedAt,
    this.version,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentSpaceId': ?agentSpaceId,
      'assetId': ?assetId,
      'content': ?pulumi.Input.mapOptionalInputValue<AssetFileContent, Map<String, dynamic>>(content, (value) => value.toMap()),
      'createdAt': ?createdAt,
      'metadata': ?metadata,
      'metadataActual': ?metadataActual,
      'path': ?path,
      'region': ?region,
      'updatedAt': ?updatedAt,
      'version': ?version,
    };
  }

  factory AssetFileState.fromMap(Map<String, dynamic> map) {
    return AssetFileState(
      agentSpaceId: (() { final guardedValue = map['agentSpaceId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      assetId: (() { final guardedValue = map['assetId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      content: (() { final guardedValue = map['content']; if (guardedValue == null) return null; return pulumi.Input.fromValue(AssetFileContent.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      createdAt: (() { final guardedValue = map['createdAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      metadata: (() { final guardedValue = map['metadata']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      metadataActual: (() { final guardedValue = map['metadataActual']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      path: (() { final guardedValue = map['path']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      updatedAt: (() { final guardedValue = map['updatedAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      version: (() { final guardedValue = map['version']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
    );
  }
}
