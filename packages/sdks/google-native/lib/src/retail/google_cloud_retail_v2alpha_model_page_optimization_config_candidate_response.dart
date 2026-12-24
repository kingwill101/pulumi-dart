// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A candidate to consider for a given panel. Currently only ServingConfig are valid candidates.
class const GoogleCloudRetailV2alphaModelPageOptimizationConfigCandidateResponse({
  /// This has to be a valid ServingConfig identifier. For example, for a ServingConfig with full name: `projects/*/locations/global/catalogs/default_catalog/servingConfigs/my_candidate_config`, this would be `my_candidate_config`.
  required final pulumi.Input<String> servingConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'servingConfigId': servingConfigId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      servingConfigId: pulumi.decodeInput(
        map['servingConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
