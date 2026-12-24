// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'retention_policy_properties.dart';

/// {@template pulumi_durabletask_retention_policy_args_doc}
/// The set of arguments for RetentionPolicy.
/// {@endtemplate}
/// {@macro pulumi_durabletask_retention_policy_args_doc}
class const RetentionPolicyArgs({
  /// The resource-specific properties for this resource.
  final pulumi.Input<RetentionPolicyProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Scheduler
  required final pulumi.Input<String> schedulerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            RetentionPolicyProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'schedulerName': schedulerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        RetentionPolicyProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schedulerName: pulumi.decodeInput(
        map['schedulerName'],
        pulumi.decodeString,
      ),
    );
  }
}
