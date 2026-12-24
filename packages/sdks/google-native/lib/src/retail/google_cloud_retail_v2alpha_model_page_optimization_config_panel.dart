// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2alpha_model_page_optimization_config_candidate.dart';

/// An individual panel with a list of ServingConfigs to consider for it.
class const GoogleCloudRetailV2alphaModelPageOptimizationConfigPanel({
  /// The candidates to consider on the panel.
  required final pulumi.Input<
    List<GoogleCloudRetailV2alphaModelPageOptimizationConfigCandidate>
  >
  candidates,

  /// The default candidate. If the model fails at serving time, we fall back to the default.
  required final pulumi.Input<
    GoogleCloudRetailV2alphaModelPageOptimizationConfigCandidate
  >
  defaultCandidate,

  /// Optional. The name to display for the panel.
  final pulumi.Input<String?>? displayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'candidates':
          pulumi.Input.mapInputValue<
            List<GoogleCloudRetailV2alphaModelPageOptimizationConfigCandidate>,
            List<Map<String, dynamic>>
          >(
            candidates,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRetailV2alphaModelPageOptimizationConfigCandidate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultCandidate':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2alphaModelPageOptimizationConfigCandidate,
            Map<String, dynamic>
          >(defaultCandidate, (value) => value.toMap()),
      'displayName': ?displayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      candidates: pulumi.decodeInput(
        map['candidates'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRetailV2alphaModelPageOptimizationConfigCandidate.fromMap,
        ),
      ),
      defaultCandidate: pulumi.decodeObjectInput(
        map['defaultCandidate'],
        GoogleCloudRetailV2alphaModelPageOptimizationConfigCandidate.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
    );
  }
}
