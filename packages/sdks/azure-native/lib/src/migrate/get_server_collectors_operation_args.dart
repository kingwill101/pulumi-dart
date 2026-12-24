// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_server_collectors_operation_args_doc}
/// Arguments for getServerCollectorsOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_server_collectors_operation_args_doc}
class const GetServerCollectorsOperationArgs({
  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Physical server collector ARM name
  required final pulumi.Input<String> serverCollectorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
      'serverCollectorName': serverCollectorName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverCollectorName: pulumi.decodeInput(
        map['serverCollectorName'],
        pulumi.decodeString,
      ),
    );
  }
}
