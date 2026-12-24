// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'polling_options_response.dart';

/// Async options that determine when a resource should finish.
class const AsyncOptionsResponse({
  /// Method regex where this policy will apply.
  required final pulumi.Input<String> methodMatch,

  /// Deployment manager will poll instances for this API resource setting a RUNNING state, and blocking until polling conditions tell whether the resource is completed or failed.
  required final pulumi.Input<PollingOptionsResponse> pollingOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'methodMatch': methodMatch,
      'pollingOptions':
          pulumi.Input.mapInputValue<
            PollingOptionsResponse,
            Map<String, dynamic>
          >(pollingOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      methodMatch: pulumi.decodeInput(map['methodMatch'], pulumi.decodeString),
      pollingOptions: pulumi.decodeObjectInput(
        map['pollingOptions'],
        PollingOptionsResponse.fromMap,
      ),
    );
  }
}
