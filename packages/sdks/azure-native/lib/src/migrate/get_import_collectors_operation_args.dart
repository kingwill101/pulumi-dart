// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_import_collectors_operation_args_doc}
/// Arguments for getImportCollectorsOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_import_collectors_operation_args_doc}
class const GetImportCollectorsOperationArgs({
  /// Import collector ARM name
  required final pulumi.Input<String> importCollectorName,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'importCollectorName': importCollectorName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      importCollectorName: pulumi.decodeInput(
        map['importCollectorName'],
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
