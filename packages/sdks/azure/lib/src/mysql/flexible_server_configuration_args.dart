// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mysql_flexible_server_configuration_flexible_server_configuration_args_doc}
/// The set of arguments for FlexibleServerConfiguration.
/// {@endtemplate}
/// {@macro pulumi_mysql_flexible_server_configuration_flexible_server_configuration_args_doc}
class const FlexibleServerConfigurationArgs({
  /// Specifies the name of the MySQL Flexible Server Configuration, which needs [to be a valid MySQL configuration name](https://dev.mysql.com/doc/refman/5.7/en/server-configuration.html). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which the MySQL Flexible Server exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the name of the MySQL Flexible Server. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serverName,

  /// Specifies the value of the MySQL Flexible Server Configuration. See the MySQL documentation for valid values.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
