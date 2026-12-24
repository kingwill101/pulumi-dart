// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snippets_metadata.dart';

/// {@template pulumi_index_snippets_snippets_args_doc}
/// The set of arguments for Snippets.
/// {@endtemplate}
/// {@macro pulumi_index_snippets_snippets_args_doc}
class const SnippetsArgs({
  /// The list of files belonging to the snippet.
  required final pulumi.Input<List<String>> files,

  /// Metadata about the snippet.
  required final pulumi.Input<SnippetsMetadata> metadata,

  /// The identifying name of the snippet.
  required final pulumi.Input<String> snippetName,

  /// The unique ID of the zone.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'files': files,
      'metadata':
          pulumi.Input.mapInputValue<SnippetsMetadata, Map<String, dynamic>>(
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
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        SnippetsMetadata.fromMap,
      ),
      snippetName: pulumi.decodeInput(map['snippetName'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
