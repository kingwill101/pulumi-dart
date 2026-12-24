// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snippet_file.dart';
import 'snippet_metadata.dart';

/// Input properties used for looking up and filtering Snippet resources.
class const SnippetState({
  /// Indicates when the snippet was created.
  final pulumi.Input<String?>? createdOn,

  /// The list of files belonging to the snippet.
  final pulumi.Input<List<SnippetFile>?>? files,

  /// Provide metadata about the snippet.
  final pulumi.Input<SnippetMetadata?>? metadata,

  /// Indicates when the snippet was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// Identify the snippet.
  final pulumi.Input<String?>? snippetName,

  /// Use this field to specify the unique ID of the zone.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': ?createdOn,
      'files':
          ?pulumi.Input.mapOptionalInputValue<
            List<SnippetFile>,
            List<Map<String, dynamic>>
          >(
            files,
            (value) =>
                pulumi.Input.encodeList<SnippetFile, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            SnippetMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'modifiedOn': ?modifiedOn,
      'snippetName': ?snippetName,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      files: pulumi.decodeOptionalInput(
        map['files'],
        (value) => pulumi.decodeObjectList(value, SnippetFile.fromMap),
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        SnippetMetadata.fromMap,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      snippetName: pulumi.decodeOptionalInput(
        map['snippetName'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
