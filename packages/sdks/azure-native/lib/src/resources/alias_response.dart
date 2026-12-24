// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alias_path_metadata_response.dart';
import 'alias_path_response.dart';
import 'alias_pattern_response.dart';

/// The alias type.
class const AliasResponse({
  /// The default alias path metadata. Applies to the default path and to any alias path that doesn't have metadata
  required final pulumi.Input<AliasPathMetadataResponse> defaultMetadata,

  /// The default path for an alias.
  final pulumi.Input<String?>? defaultPath,

  /// The default pattern for an alias.
  final pulumi.Input<AliasPatternResponse?>? defaultPattern,

  /// The alias name.
  final pulumi.Input<String?>? name,

  /// The paths for an alias.
  final pulumi.Input<List<AliasPathResponse>?>? paths,

  /// The type of the alias.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultMetadata':
          pulumi.Input.mapInputValue<
            AliasPathMetadataResponse,
            Map<String, dynamic>
          >(defaultMetadata, (value) => value.toMap()),
      'defaultPath': ?defaultPath,
      'defaultPattern':
          ?pulumi.Input.mapOptionalInputValue<
            AliasPatternResponse,
            Map<String, dynamic>
          >(defaultPattern, (value) => value.toMap()),
      'name': ?name,
      'paths':
          ?pulumi.Input.mapOptionalInputValue<
            List<AliasPathResponse>,
            List<Map<String, dynamic>>
          >(
            paths,
            (value) =>
                pulumi.Input.encodeList<
                  AliasPathResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultMetadata: pulumi.decodeObjectInput(
        map['defaultMetadata'],
        AliasPathMetadataResponse.fromMap,
      ),
      defaultPath: pulumi.decodeOptionalInput(
        map['defaultPath'],
        pulumi.decodeString,
      ),
      defaultPattern: pulumi.decodeOptionalObjectInput(
        map['defaultPattern'],
        AliasPatternResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeObjectList(value, AliasPathResponse.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
