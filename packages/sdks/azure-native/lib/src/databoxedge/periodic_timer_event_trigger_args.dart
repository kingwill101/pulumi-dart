// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'periodic_timer_source_info.dart';
import 'role_sink_info.dart';

/// {@template pulumi_databoxedge_periodic_timer_event_trigger_args_doc}
/// The set of arguments for PeriodicTimerEventTrigger.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_periodic_timer_event_trigger_args_doc}
class const PeriodicTimerEventTriggerArgs({
  /// A custom context tag typically used to correlate the trigger against its usage. For example, if a periodic timer trigger is intended for certain specific IoT modules in the device, the tag can be the name or the image URL of the module.
  final pulumi.Input<String?>? customContextTag,

  /// Creates or updates a trigger
  required final pulumi.Input<String> deviceName,

  /// Trigger Kind.
  /// Expected value is 'PeriodicTimerEvent'.
  required final pulumi.Input<String> kind,

  /// The trigger name.
  final pulumi.Input<String?>? name,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Role Sink information.
  required final pulumi.Input<RoleSinkInfo> sinkInfo,

  /// Periodic timer details.
  required final pulumi.Input<PeriodicTimerSourceInfo> sourceInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customContextTag': ?customContextTag,
      'deviceName': deviceName,
      'kind': kind,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'sinkInfo':
          pulumi.Input.mapInputValue<RoleSinkInfo, Map<String, dynamic>>(
            sinkInfo,
            (value) => value.toMap(),
          ),
      'sourceInfo':
          pulumi.Input.mapInputValue<
            PeriodicTimerSourceInfo,
            Map<String, dynamic>
          >(sourceInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customContextTag: pulumi.decodeOptionalInput(
        map['customContextTag'],
        pulumi.decodeString,
      ),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sinkInfo: pulumi.decodeObjectInput(map['sinkInfo'], RoleSinkInfo.fromMap),
      sourceInfo: pulumi.decodeObjectInput(
        map['sourceInfo'],
        PeriodicTimerSourceInfo.fromMap,
      ),
    );
  }
}
