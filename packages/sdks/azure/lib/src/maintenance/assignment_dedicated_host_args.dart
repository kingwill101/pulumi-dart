// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_maintenance_assignment_dedicated_host_assignment_dedicated_host_args_doc}
/// The set of arguments for AssignmentDedicatedHost.
/// {@endtemplate}
/// {@macro pulumi_maintenance_assignment_dedicated_host_assignment_dedicated_host_args_doc}
class const AssignmentDedicatedHostArgs({
  /// Specifies the Dedicated Host ID to which the Maintenance Configuration will be assigned. Changing this forces a new resource to be created.
  required final pulumi.Input<String> dedicatedHostId,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the ID of the Maintenance Configuration Resource. Changing this forces a new resource to be created.
  required final pulumi.Input<String> maintenanceConfigurationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedicatedHostId': dedicatedHostId,
      'location': ?location,
      'maintenanceConfigurationId': maintenanceConfigurationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dedicatedHostId: pulumi.decodeInput(
        map['dedicatedHostId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceConfigurationId: pulumi.decodeInput(
        map['maintenanceConfigurationId'],
        pulumi.decodeString,
      ),
    );
  }
}
