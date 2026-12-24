// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databasewatcher_target_args_doc}
/// The set of arguments for Target.
/// {@endtemplate}
/// {@macro pulumi_databasewatcher_target_args_doc}
class const TargetArgs({
  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The target resource name.
  final pulumi.Input<String?>? targetName,

  /// The database watcher name.
  required final pulumi.Input<String> watcherName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'targetName': ?targetName,
      'watcherName': watcherName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      targetName: pulumi.decodeOptionalInput(
        map['targetName'],
        pulumi.decodeString,
      ),
      watcherName: pulumi.decodeInput(map['watcherName'], pulumi.decodeString),
    );
  }
}
