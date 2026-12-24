// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_snippets_get_snippets_args_doc}
/// Arguments for getSnippets.
/// {@endtemplate}
/// {@macro pulumi_index_get_snippets_get_snippets_args_doc}
class const GetSnippetsArgs({
  /// The identifying name of the snippet.
  required final pulumi.Input<String> snippetName,

  /// The unique ID of the zone.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'snippetName': snippetName, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snippetName: pulumi.decodeInput(map['snippetName'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
