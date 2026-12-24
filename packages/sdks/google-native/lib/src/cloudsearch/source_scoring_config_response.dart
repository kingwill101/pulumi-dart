// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Set the scoring configuration. This allows modifying the ranking of results for a source.
class const SourceScoringConfigResponse({
  /// Importance of the source.
  required final pulumi.Input<String> sourceImportance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourceImportance': sourceImportance};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceImportance: pulumi.decodeInput(
        map['sourceImportance'],
        pulumi.decodeString,
      ),
    );
  }
}
