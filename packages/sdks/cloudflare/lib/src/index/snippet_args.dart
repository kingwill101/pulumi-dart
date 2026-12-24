// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snippet_file.dart';
import 'snippet_metadata.dart';

/// {@template pulumi_index_snippet_snippet_args_doc}
/// The set of arguments for Snippet.
/// {@endtemplate}
/// {@macro pulumi_index_snippet_snippet_args_doc}
class const SnippetArgs({
  /// The list of files belonging to the snippet.
  required final pulumi.Input<List<SnippetFile>> files,

  /// Provide metadata about the snippet.
  required final pulumi.Input<SnippetMetadata> metadata,

  /// Identify the snippet.
  required final pulumi.Input<String> snippetName,

  /// Use this field to specify the unique ID of the zone.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'files':
          pulumi.Input.mapInputValue<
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
          pulumi.Input.mapInputValue<SnippetMetadata, Map<String, dynamic>>(
            metadata,
            (value) => value.toMap(),
          ),
      'snippetName': snippetName,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      files: pulumi.decodeInput(
        map['files'],
        (value) => pulumi.decodeObjectList(value, SnippetFile.fromMap),
      ),
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        SnippetMetadata.fromMap,
      ),
      snippetName: pulumi.decodeInput(map['snippetName'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
