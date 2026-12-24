// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_health_status_response.dart';

/// AkriService status.
class const AkriServiceStatusResponse({
  /// The health state of the AkriService.
  required final pulumi.Input<ResourceHealthStatusResponse> healthState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthState':
          pulumi.Input.mapInputValue<
            ResourceHealthStatusResponse,
            Map<String, dynamic>
          >(healthState, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthState: pulumi.decodeObjectInput(
        map['healthState'],
        ResourceHealthStatusResponse.fromMap,
      ),
    );
  }
}
