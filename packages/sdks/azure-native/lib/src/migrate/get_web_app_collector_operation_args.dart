// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_web_app_collector_operation_args_doc}
/// Arguments for getWebAppCollectorOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_web_app_collector_operation_args_doc}
class const GetWebAppCollectorOperationArgs({
  /// Web app collector ARM name.
  required final pulumi.Input<String> collectorName,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectorName': collectorName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectorName: pulumi.decodeInput(
        map['collectorName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
