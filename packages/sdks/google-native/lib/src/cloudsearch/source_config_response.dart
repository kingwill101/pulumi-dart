// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_crowding_config_response.dart';
import 'source_response.dart';
import 'source_scoring_config_response.dart';

/// Configurations for a source while processing a Search or Suggest request.
class const SourceConfigResponse({
  /// The crowding configuration for the source.
  required final pulumi.Input<SourceCrowdingConfigResponse> crowdingConfig,

  /// The scoring configuration for the source.
  required final pulumi.Input<SourceScoringConfigResponse> scoringConfig,

  /// The source for which this configuration is to be used.
  required final pulumi.Input<SourceResponse> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crowdingConfig':
          pulumi.Input.mapInputValue<
            SourceCrowdingConfigResponse,
            Map<String, dynamic>
          >(crowdingConfig, (value) => value.toMap()),
      'scoringConfig':
          pulumi.Input.mapInputValue<
            SourceScoringConfigResponse,
            Map<String, dynamic>
          >(scoringConfig, (value) => value.toMap()),
      'source':
          pulumi.Input.mapInputValue<SourceResponse, Map<String, dynamic>>(
            source,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crowdingConfig: pulumi.decodeObjectInput(
        map['crowdingConfig'],
        SourceCrowdingConfigResponse.fromMap,
      ),
      scoringConfig: pulumi.decodeObjectInput(
        map['scoringConfig'],
        SourceScoringConfigResponse.fromMap,
      ),
      source: pulumi.decodeObjectInput(map['source'], SourceResponse.fromMap),
    );
  }
}
