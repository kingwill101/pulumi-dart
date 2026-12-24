// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_scoring_config_source_importance.dart';

/// Set the scoring configuration. This allows modifying the ranking of results for a source.
class const SourceScoringConfig({
  /// Importance of the source.
  final pulumi.Input<SourceScoringConfigSourceImportance?>? sourceImportance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceImportance':
          ?pulumi.Input.mapOptionalInputValue<
            SourceScoringConfigSourceImportance,
            String
          >(sourceImportance, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceImportance: pulumi.decodeEnumOptionalInput(
        map['sourceImportance'],
        SourceScoringConfigSourceImportance.fromValue,
      ),
    );
  }
}
