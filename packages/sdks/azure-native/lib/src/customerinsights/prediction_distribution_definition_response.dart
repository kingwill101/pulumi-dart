// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prediction_distribution_definition_response_distributions.dart';

/// The definition of the prediction distribution.
class const PredictionDistributionDefinitionResponse({
  /// Distributions of the prediction.
  final pulumi.Input<
    List<PredictionDistributionDefinitionResponseDistributions>?
  >?
  distributions,

  /// Total negatives in the distribution.
  final pulumi.Input<double?>? totalNegatives,

  /// Total positive in the distribution.
  final pulumi.Input<double?>? totalPositives,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distributions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PredictionDistributionDefinitionResponseDistributions>,
            List<Map<String, dynamic>>
          >(
            distributions,
            (value) =>
                pulumi.Input.encodeList<
                  PredictionDistributionDefinitionResponseDistributions,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'totalNegatives': ?totalNegatives,
      'totalPositives': ?totalPositives,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distributions: pulumi.decodeOptionalInput(
        map['distributions'],
        (value) => pulumi.decodeObjectList(
          value,
          PredictionDistributionDefinitionResponseDistributions.fromMap,
        ),
      ),
      totalNegatives: pulumi.decodeOptionalInput(
        map['totalNegatives'],
        pulumi.decodeNumber,
      ),
      totalPositives: pulumi.decodeOptionalInput(
        map['totalPositives'],
        pulumi.decodeNumber,
      ),
    );
  }
}
