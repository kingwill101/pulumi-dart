// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rollout_metadata_response.dart';
import 'cloud_run_metadata_response.dart';

/// Metadata includes information associated with a `Rollout`.
class const MetadataResponse({
  /// AutomationRolloutMetadata contains the information about the interactions between Automation service and this rollout.
  required final pulumi.Input<AutomationRolloutMetadataResponse> automation,

  /// The name of the Cloud Run Service that is associated with a `Rollout`.
  required final pulumi.Input<CloudRunMetadataResponse> cloudRun,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automation':
          pulumi.Input.mapInputValue<
            AutomationRolloutMetadataResponse,
            Map<String, dynamic>
          >(automation, (value) => value.toMap()),
      'cloudRun':
          pulumi.Input.mapInputValue<
            CloudRunMetadataResponse,
            Map<String, dynamic>
          >(cloudRun, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automation: pulumi.decodeObjectInput(
        map['automation'],
        AutomationRolloutMetadataResponse.fromMap,
      ),
      cloudRun: pulumi.decodeObjectInput(
        map['cloudRun'],
        CloudRunMetadataResponse.fromMap,
      ),
    );
  }
}
