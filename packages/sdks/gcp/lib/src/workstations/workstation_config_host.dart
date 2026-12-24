// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workstation_config_host_gce_instance.dart';

class const WorkstationConfigHost({
  /// A runtime using a Compute Engine instance.
  /// Structure is documented below.
  final pulumi.Input<WorkstationConfigHostGceInstance?>? gceInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gceInstance':
          ?pulumi.Input.mapOptionalInputValue<
            WorkstationConfigHostGceInstance,
            Map<String, dynamic>
          >(gceInstance, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gceInstance: pulumi.decodeOptionalObjectInput(
        map['gceInstance'],
        WorkstationConfigHostGceInstance.fromMap,
      ),
    );
  }
}
