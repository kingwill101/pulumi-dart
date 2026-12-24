// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'run_book_draft_content_link_hash.dart';

class const RunBookDraftContentLink({
  /// A `hash` block as defined below.
  final pulumi.Input<RunBookDraftContentLinkHash?>? hash,

  /// The URI of the runbook content.
  required final pulumi.Input<String> uri,

  /// Specifies the version of the content
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hash':
          ?pulumi.Input.mapOptionalInputValue<
            RunBookDraftContentLinkHash,
            Map<String, dynamic>
          >(hash, (value) => value.toMap()),
      'uri': uri,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hash: pulumi.decodeOptionalObjectInput(
        map['hash'],
        RunBookDraftContentLinkHash.fromMap,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
