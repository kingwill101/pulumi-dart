// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snippets_metadata.dart';

/// Input properties used for looking up and filtering Snippets resources.
class const SnippetsState({
  /// The timestamp of when the snippet was created.
  final pulumi.Input<String?>? createdOn,

  /// The list of files belonging to the snippet.
  final pulumi.Input<List<String>?>? files,

  /// Metadata about the snippet.
  final pulumi.Input<SnippetsMetadata?>? metadata,

  /// The timestamp of when the snippet was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// The identifying name of the snippet.
  final pulumi.Input<String?>? snippetName,

  /// The unique ID of the zone.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': ?createdOn,
      'files': ?files,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            SnippetsMetadata,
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
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        SnippetsMetadata.fromMap,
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
