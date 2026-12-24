// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_properties.dart';

/// {@template pulumi_containerregistry_task_run_args_doc}
/// The set of arguments for TaskRun.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_task_run_args_doc}
class const TaskRunArgs({
  /// How the run should be forced to rerun even if the run request configuration has not changed
  final pulumi.Input<String?>? forceUpdateTag,

  /// Identity for the resource.
  final pulumi.Input<IdentityProperties?>? identity,

  /// The location of the resource
  final pulumi.Input<String?>? location,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group to which the container registry belongs.
  required final pulumi.Input<String> resourceGroupName,

  /// The request (parameters) for the run
  final pulumi.Input<dynamic>? runRequest,

  /// The name of the task run.
  final pulumi.Input<String?>? taskRunName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forceUpdateTag': ?forceUpdateTag,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityProperties,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'runRequest': ?runRequest,
      'taskRunName': ?taskRunName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forceUpdateTag: pulumi.decodeOptionalInput(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        IdentityProperties.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runRequest: pulumi.decodeOptionalInput(
        map['runRequest'],
        (value) => value,
      ),
      taskRunName: pulumi.decodeOptionalInput(
        map['taskRunName'],
        pulumi.decodeString,
      ),
    );
  }
}
