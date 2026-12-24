// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source.dart';
import 'source_crowding_config.dart';
import 'source_scoring_config.dart';

/// Configurations for a source while processing a Search or Suggest request.
class const SourceConfig({
  /// The crowding configuration for the source.
  final pulumi.Input<SourceCrowdingConfig?>? crowdingConfig,

  /// The scoring configuration for the source.
  final pulumi.Input<SourceScoringConfig?>? scoringConfig,

  /// The source for which this configuration is to be used.
  final pulumi.Input<Source?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crowdingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SourceCrowdingConfig,
            Map<String, dynamic>
          >(crowdingConfig, (value) => value.toMap()),
      'scoringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SourceScoringConfig,
            Map<String, dynamic>
          >(scoringConfig, (value) => value.toMap()),
      'source':
          ?pulumi.Input.mapOptionalInputValue<Source, Map<String, dynamic>>(
            source,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crowdingConfig: pulumi.decodeOptionalObjectInput(
        map['crowdingConfig'],
        SourceCrowdingConfig.fromMap,
      ),
      scoringConfig: pulumi.decodeOptionalObjectInput(
        map['scoringConfig'],
        SourceScoringConfig.fromMap,
      ),
      source: pulumi.decodeOptionalObjectInput(map['source'], Source.fromMap),
    );
  }
}
