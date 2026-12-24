// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_connection_invocation_connectivity_parameters_resource_parameters.dart';

class const EventConnectionInvocationConnectivityParameters({
  /// The parameters for EventBridge to use when invoking the resource endpoint. Documented below.
  required final pulumi.Input<
    EventConnectionInvocationConnectivityParametersResourceParameters
  >
  resourceParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceParameters':
          pulumi.Input.mapInputValue<
            EventConnectionInvocationConnectivityParametersResourceParameters,
            Map<String, dynamic>
          >(resourceParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceParameters: pulumi.decodeObjectInput(
        map['resourceParameters'],
        EventConnectionInvocationConnectivityParametersResourceParameters
            .fromMap,
      ),
    );
  }
}
