// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'polling_options_deploymentmanager_v2beta.dart';

/// Async options that determine when a resource should finish.
class const AsyncOptionsDeploymentmanagerV2beta({
  /// Method regex where this policy will apply.
  final pulumi.Input<String?>? methodMatch,

  /// Deployment manager will poll instances for this API resource setting a RUNNING state, and blocking until polling conditions tell whether the resource is completed or failed.
  final pulumi.Input<PollingOptionsDeploymentmanagerV2beta?>? pollingOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'methodMatch': ?methodMatch,
      'pollingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            PollingOptionsDeploymentmanagerV2beta,
            Map<String, dynamic>
          >(pollingOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      methodMatch: pulumi.decodeOptionalInput(
        map['methodMatch'],
        pulumi.decodeString,
      ),
      pollingOptions: pulumi.decodeOptionalObjectInput(
        map['pollingOptions'],
        PollingOptionsDeploymentmanagerV2beta.fromMap,
      ),
    );
  }
}
