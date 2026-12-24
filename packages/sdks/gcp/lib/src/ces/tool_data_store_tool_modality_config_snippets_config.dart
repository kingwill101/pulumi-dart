// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolDataStoreToolModalityConfigSnippetsConfig({
  /// Whether snippets are enabled.
  final pulumi.Input<bool?>? enableSnippets,

  /// Number of snippets to return per query.
  /// If unset, returns all snippets from the service by default.
  final pulumi.Input<int?>? maxSnippets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableSnippets': ?enableSnippets,
      'maxSnippets': ?maxSnippets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableSnippets: pulumi.decodeOptionalInput(
        map['enableSnippets'],
        pulumi.decodeBool,
      ),
      maxSnippets: pulumi.decodeOptionalInput(
        map['maxSnippets'],
        pulumi.decodeInt,
      ),
    );
  }
}
