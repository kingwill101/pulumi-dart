// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicebus_migration_config_args_doc}
/// The set of arguments for MigrationConfig.
/// {@endtemplate}
/// {@macro pulumi_servicebus_migration_config_args_doc}
class const MigrationConfigArgs({
  /// The configuration name. Should always be $default.
  final pulumi.Input<String?>? configName,

  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// Name to access Standard Namespace after migration
  required final pulumi.Input<String> postMigrationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Existing premium Namespace ARM Id name which has no entities, will be used for migration
  required final pulumi.Input<String> targetNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configName': ?configName,
      'namespaceName': namespaceName,
      'postMigrationName': postMigrationName,
      'resourceGroupName': resourceGroupName,
      'targetNamespace': targetNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configName: pulumi.decodeOptionalInput(
        map['configName'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      postMigrationName: pulumi.decodeInput(
        map['postMigrationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      targetNamespace: pulumi.decodeInput(
        map['targetNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
