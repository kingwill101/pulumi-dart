// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alias_path_metadata_response.dart';
import 'alias_pattern_response.dart';

/// The type of the paths for alias.
class const AliasPathResponse({
  /// The API versions.
  final pulumi.Input<List<String>?>? apiVersions,

  /// The metadata of the alias path. If missing, fall back to the default metadata of the alias.
  required final pulumi.Input<AliasPathMetadataResponse> metadata,

  /// The path of an alias.
  final pulumi.Input<String?>? path,

  /// The pattern for an alias path.
  final pulumi.Input<AliasPatternResponse?>? pattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersions': ?apiVersions,
      'metadata':
          pulumi.Input.mapInputValue<
            AliasPathMetadataResponse,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'path': ?path,
      'pattern':
          ?pulumi.Input.mapOptionalInputValue<
            AliasPatternResponse,
            Map<String, dynamic>
          >(pattern, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersions: pulumi.decodeOptionalInput(
        map['apiVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        AliasPathMetadataResponse.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      pattern: pulumi.decodeOptionalObjectInput(
        map['pattern'],
        AliasPatternResponse.fromMap,
      ),
    );
  }
}
