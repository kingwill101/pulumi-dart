// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_state_details_response.dart';

/// An object that represents the status of ingress on an environment.
class const IngressEnvironmentStatusResponse({
  /// This string represents the state of ingress operations on an environment. It can be "Disabled", "Ready", "Running", "Paused" or "Unknown"
  final pulumi.Input<String?>? state,

  /// An object that contains the details about an environment's state.
  required final pulumi.Input<EnvironmentStateDetailsResponse> stateDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'state': ?state,
      'stateDetails':
          pulumi.Input.mapInputValue<
            EnvironmentStateDetailsResponse,
            Map<String, dynamic>
          >(stateDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateDetails: pulumi.decodeObjectInput(
        map['stateDetails'],
        EnvironmentStateDetailsResponse.fromMap,
      ),
    );
  }
}
