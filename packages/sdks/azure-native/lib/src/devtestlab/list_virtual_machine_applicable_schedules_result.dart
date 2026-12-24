// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_response.dart';
import 'system_data_response.dart';

/// Result data returned by listVirtualMachineApplicableSchedules.
class const ListVirtualMachineApplicableSchedulesResult({
  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The auto-shutdown schedule, if one has been set at the lab or lab resource level.
  final ScheduleResponse? labVmsShutdown,

  /// The auto-startup schedule, if one has been set at the lab or lab resource level.
  final ScheduleResponse? labVmsStartup,

  /// The location of the resource.
  final String? location,

  /// The name of the resource
  final String? name,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The tags of the resource.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'labVmsShutdown': ?labVmsShutdown?.toMap(),
      'labVmsStartup': ?labVmsStartup?.toMap(),
      'location': ?location,
      'name': ?name,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labVmsShutdown: pulumi.decodeNullableObject(
        map['labVmsShutdown'],
        ScheduleResponse.fromMap,
      ),
      labVmsStartup: pulumi.decodeNullableObject(
        map['labVmsStartup'],
        ScheduleResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
