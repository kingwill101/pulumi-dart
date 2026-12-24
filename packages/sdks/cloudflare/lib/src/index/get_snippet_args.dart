// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_snippet_get_snippet_args_doc}
/// Arguments for getSnippet.
/// {@endtemplate}
/// {@macro pulumi_index_get_snippet_get_snippet_args_doc}
class const GetSnippetArgs({
  /// Identify the snippet.
  required final pulumi.Input<String> snippetName,

  /// Use this field to specify the unique ID of the zone.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'snippetName': snippetName, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snippetName: pulumi.decodeInput(map['snippetName'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
