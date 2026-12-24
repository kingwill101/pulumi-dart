// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'release_ready_condition_response.dart';
import 'skaffold_supported_condition_response.dart';

/// ReleaseCondition contains all conditions relevant to a Release.
class const ReleaseConditionResponse({
  /// Details around the Releases's overall status.
  required final pulumi.Input<ReleaseReadyConditionResponse>
  releaseReadyCondition,

  /// Details around the support state of the release's skaffold version.
  required final pulumi.Input<SkaffoldSupportedConditionResponse>
  skaffoldSupportedCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'releaseReadyCondition':
          pulumi.Input.mapInputValue<
            ReleaseReadyConditionResponse,
            Map<String, dynamic>
          >(releaseReadyCondition, (value) => value.toMap()),
      'skaffoldSupportedCondition':
          pulumi.Input.mapInputValue<
            SkaffoldSupportedConditionResponse,
            Map<String, dynamic>
          >(skaffoldSupportedCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      releaseReadyCondition: pulumi.decodeObjectInput(
        map['releaseReadyCondition'],
        ReleaseReadyConditionResponse.fromMap,
      ),
      skaffoldSupportedCondition: pulumi.decodeObjectInput(
        map['skaffoldSupportedCondition'],
        SkaffoldSupportedConditionResponse.fromMap,
      ),
    );
  }
}
