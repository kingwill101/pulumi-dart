// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbformysql_configuration_args_doc}
/// The set of arguments for Configuration.
/// {@endtemplate}
/// {@macro pulumi_dbformysql_configuration_args_doc}
class const ConfigurationArgs({
  /// The name of the server configuration.
  final pulumi.Input<String?>? configurationName,

  /// Current value of the configuration.
  final pulumi.Input<String?>? currentValue,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// Source of the configuration.
  final pulumi.Input<dynamic>? source,

  /// Value of the configuration.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationName': ?configurationName,
      'currentValue': ?currentValue,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'source': ?source,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationName: pulumi.decodeOptionalInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      currentValue: pulumi.decodeOptionalInput(
        map['currentValue'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], (value) => value),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
