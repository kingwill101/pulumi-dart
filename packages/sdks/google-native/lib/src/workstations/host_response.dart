// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gce_instance_response.dart';

/// Runtime host for a workstation.
class const HostResponse({
  /// Specifies a Compute Engine instance as the host.
  required final pulumi.Input<GceInstanceResponse> gceInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gceInstance':
          pulumi.Input.mapInputValue<GceInstanceResponse, Map<String, dynamic>>(
            gceInstance,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gceInstance: pulumi.decodeObjectInput(
        map['gceInstance'],
        GceInstanceResponse.fromMap,
      ),
    );
  }
}
