// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_window_target_target.dart';

/// {@template pulumi_ssm_maintenance_window_target_maintenance_window_target_args_doc}
/// The set of arguments for MaintenanceWindowTarget.
/// {@endtemplate}
/// {@macro pulumi_ssm_maintenance_window_target_maintenance_window_target_args_doc}
class const MaintenanceWindowTargetArgs({
  /// The description of the maintenance window target.
  final pulumi.Input<String?>? description,

  /// The name of the maintenance window target.
  final pulumi.Input<String?>? name,

  /// User-provided value that will be included in any CloudWatch events raised while running tasks for these targets in this Maintenance Window.
  final pulumi.Input<String?>? ownerInformation,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The type of target being registered with the Maintenance Window. Possible values are `INSTANCE` and `RESOURCE_GROUP`.
  required final pulumi.Input<String> resourceType,

  /// The targets to register with the maintenance window. In other words, the instances to run commands on when the maintenance window runs. You can specify targets using instance IDs, resource group names, or tags that have been applied to instances. For more information about these examples formats see
  /// (https://docs.aws.amazon.com/systems-manager/latest/userguide/mw-cli-tutorial-targets-examples.html)
  required final pulumi.Input<List<MaintenanceWindowTargetTarget>> targets,

  /// The ID of the maintenance window to register the target with.
  required final pulumi.Input<String> windowId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'ownerInformation': ?ownerInformation,
      'region': ?region,
      'resourceType': resourceType,
      'targets':
          pulumi.Input.mapInputValue<
            List<MaintenanceWindowTargetTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  MaintenanceWindowTargetTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'windowId': windowId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerInformation: pulumi.decodeOptionalInput(
        map['ownerInformation'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      targets: pulumi.decodeInput(
        map['targets'],
        (value) => pulumi.decodeObjectList(
          value,
          MaintenanceWindowTargetTarget.fromMap,
        ),
      ),
      windowId: pulumi.decodeInput(map['windowId'], pulumi.decodeString),
    );
  }
}
