// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gce_instance.dart';

/// Runtime host for a workstation.
class const Host({
  /// Specifies a Compute Engine instance as the host.
  final pulumi.Input<GceInstance?>? gceInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gceInstance':
          ?pulumi.Input.mapOptionalInputValue<
            GceInstance,
            Map<String, dynamic>
          >(gceInstance, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gceInstance: pulumi.decodeOptionalObjectInput(
        map['gceInstance'],
        GceInstance.fromMap,
      ),
    );
  }
}
