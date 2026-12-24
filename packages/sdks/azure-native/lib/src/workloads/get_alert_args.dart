// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workloads_get_alert_args_doc}
/// Arguments for getAlert.
/// {@endtemplate}
/// {@macro pulumi_workloads_get_alert_args_doc}
class const GetAlertArgs({
  /// Name of the SAP monitor alert resource.
  required final pulumi.Input<String> alertName,

  /// Name of the SAP monitor resource.
  required final pulumi.Input<String> monitorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertName': alertName,
      'monitorName': monitorName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertName: pulumi.decodeInput(map['alertName'], pulumi.decodeString),
      monitorName: pulumi.decodeInput(map['monitorName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
