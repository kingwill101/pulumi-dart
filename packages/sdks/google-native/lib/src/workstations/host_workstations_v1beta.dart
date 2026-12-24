// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gce_instance_workstations_v1beta.dart';

/// Runtime host for a workstation.
class const HostWorkstationsV1beta({
  /// Specifies a Compute Engine instance as the host.
  final pulumi.Input<GceInstanceWorkstationsV1beta?>? gceInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gceInstance':
          ?pulumi.Input.mapOptionalInputValue<
            GceInstanceWorkstationsV1beta,
            Map<String, dynamic>
          >(gceInstance, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gceInstance: pulumi.decodeOptionalObjectInput(
        map['gceInstance'],
        GceInstanceWorkstationsV1beta.fromMap,
      ),
    );
  }
}
