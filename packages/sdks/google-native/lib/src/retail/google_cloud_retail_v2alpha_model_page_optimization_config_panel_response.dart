// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2alpha_model_page_optimization_config_candidate_response.dart';

/// An individual panel with a list of ServingConfigs to consider for it.
class const GoogleCloudRetailV2alphaModelPageOptimizationConfigPanelResponse({
  /// The candidates to consider on the panel.
  required final pulumi.Input<
    List<GoogleCloudRetailV2alphaModelPageOptimizationConfigCandidateResponse>
  >
  candidates,

  /// The default candidate. If the model fails at serving time, we fall back to the default.
  required final pulumi.Input<
    GoogleCloudRetailV2alphaModelPageOptimizationConfigCandidateResponse
  >
  defaultCandidate,

  /// Optional. The name to display for the panel.
  required final pulumi.Input<String> displayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'candidates':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudRetailV2alphaModelPageOptimizationConfigCandidateResponse
            >,
            List<Map<String, dynamic>>
          >(
            candidates,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRetailV2alphaModelPageOptimizationConfigCandidateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultCandidate':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2alphaModelPageOptimizationConfigCandidateResponse,
            Map<String, dynamic>
          >(defaultCandidate, (value) => value.toMap()),
      'displayName': displayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      candidates: pulumi.decodeInput(
        map['candidates'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRetailV2alphaModelPageOptimizationConfigCandidateResponse
              .fromMap,
        ),
      ),
      defaultCandidate: pulumi.decodeObjectInput(
        map['defaultCandidate'],
        GoogleCloudRetailV2alphaModelPageOptimizationConfigCandidateResponse
            .fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
    );
  }
}
