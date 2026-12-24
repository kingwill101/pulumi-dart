// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devtestlab_get_service_fabric_schedule_args_doc}
/// Arguments for getServiceFabricSchedule.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_get_service_fabric_schedule_args_doc}
class const GetServiceFabricScheduleArgs({
  /// Specify the $expand query. Example: 'properties($select=status)'
  final pulumi.Input<String?>? expand,

  /// labs
  required final pulumi.Input<String> labName,

  /// The name of the Schedule
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// servicefabrics
  required final pulumi.Input<String> serviceFabricName,

  /// users
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'labName': labName,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'serviceFabricName': serviceFabricName,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceFabricName: pulumi.decodeInput(
        map['serviceFabricName'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
