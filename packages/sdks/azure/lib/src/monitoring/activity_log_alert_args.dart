// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_log_alert_action.dart';
import 'activity_log_alert_criteria.dart';

/// {@template pulumi_monitoring_activity_log_alert_activity_log_alert_args_doc}
/// The set of arguments for ActivityLogAlert.
/// {@endtemplate}
/// {@macro pulumi_monitoring_activity_log_alert_activity_log_alert_args_doc}
class const ActivityLogAlertArgs({
  /// One or more `action` blocks as defined below.
  final pulumi.Input<List<ActivityLogAlertAction>?>? actions,

  /// A `criteria` block as defined below.
  required final pulumi.Input<ActivityLogAlertCriteria> criteria,

  /// The description of this activity log alert.
  final pulumi.Input<String?>? description,

  /// Should this Activity Log Alert be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The Azure Region where the activity log alert rule should exist. Possible values are `global`, `westeurope`, `northeurope`, and `eastus2euap`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the activity log alert. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the activity log alert instance. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The Scope at which the Activity Log should be applied. A list of strings which could be a resource group , or a subscription, or a resource ID (such as a Storage Account).
  required final pulumi.Input<List<String>> scopes,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivityLogAlertAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  ActivityLogAlertAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'criteria':
          pulumi.Input.mapInputValue<
            ActivityLogAlertCriteria,
            Map<String, dynamic>
          >(criteria, (value) => value.toMap()),
      'description': ?description,
      'enabled': ?enabled,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'scopes': scopes,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, ActivityLogAlertAction.fromMap),
      ),
      criteria: pulumi.decodeObjectInput(
        map['criteria'],
        ActivityLogAlertCriteria.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
