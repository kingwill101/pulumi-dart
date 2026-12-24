// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicebus_get_migration_config_args_doc}
/// Arguments for getMigrationConfig.
/// {@endtemplate}
/// {@macro pulumi_servicebus_get_migration_config_args_doc}
class const GetMigrationConfigArgs({
  /// The configuration name. Should always be $default.
  required final pulumi.Input<String> configName,

  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configName': configName,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configName: pulumi.decodeInput(map['configName'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
