// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gce_instance_response_workstations_v1beta.dart';

/// Runtime host for a workstation.
class const HostResponseWorkstationsV1beta({
  /// Specifies a Compute Engine instance as the host.
  required final pulumi.Input<GceInstanceResponseWorkstationsV1beta>
  gceInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gceInstance':
          pulumi.Input.mapInputValue<
            GceInstanceResponseWorkstationsV1beta,
            Map<String, dynamic>
          >(gceInstance, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gceInstance: pulumi.decodeObjectInput(
        map['gceInstance'],
        GceInstanceResponseWorkstationsV1beta.fromMap,
      ),
    );
  }
}
