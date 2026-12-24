// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_response.dart';
import 'system_data_response.dart';

/// Schedules applicable to a virtual machine. The schedules may have been defined on a VM or on lab level.
class const ApplicableScheduleResponse({
  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  required final pulumi.Input<String> id,

  /// The auto-shutdown schedule, if one has been set at the lab or lab resource level.
  final pulumi.Input<ScheduleResponse?>? labVmsShutdown,

  /// The auto-startup schedule, if one has been set at the lab or lab resource level.
  final pulumi.Input<ScheduleResponse?>? labVmsStartup,

  /// The location of the resource.
  final pulumi.Input<String?>? location,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// The tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'labVmsShutdown':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleResponse,
            Map<String, dynamic>
          >(labVmsShutdown, (value) => value.toMap()),
      'labVmsStartup':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleResponse,
            Map<String, dynamic>
          >(labVmsStartup, (value) => value.toMap()),
      'location': ?location,
      'name': name,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      labVmsShutdown: pulumi.decodeOptionalObjectInput(
        map['labVmsShutdown'],
        ScheduleResponse.fromMap,
      ),
      labVmsStartup: pulumi.decodeOptionalObjectInput(
        map['labVmsStartup'],
        ScheduleResponse.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
