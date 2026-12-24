// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_antimalware.dart';
import 'configuration_azure_security_baseline.dart';
import 'configuration_backup.dart';

/// {@template pulumi_automanage_configuration_configuration_args_doc}
/// The set of arguments for Configuration.
/// {@endtemplate}
/// {@macro pulumi_automanage_configuration_configuration_args_doc}
class const ConfigurationArgs({
  /// A `antimalware` block as defined below.
  final pulumi.Input<ConfigurationAntimalware?>? antimalware,

  /// Whether the automation account is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? automationAccountEnabled,

  /// A `azureSecurityBaseline` block as defined below.
  final pulumi.Input<ConfigurationAzureSecurityBaseline?>?
  azureSecurityBaseline,

  /// A `backup` block as defined below.
  final pulumi.Input<ConfigurationBackup?>? backup,

  /// Whether the boot diagnostics are enabled. Defaults to `false`.
  final pulumi.Input<bool?>? bootDiagnosticsEnabled,

  /// Whether the defender for cloud is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? defenderForCloudEnabled,

  /// Whether the guest configuration is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? guestConfigurationEnabled,

  /// The Azure Region where the Automanage Configuration should exist. Changing this forces a new Automanage Configuration to be created.
  final pulumi.Input<String?>? location,

  /// Whether log analytics are enabled. Defaults to `false`.
  final pulumi.Input<bool?>? logAnalyticsEnabled,

  /// The name which should be used for this Automanage Configuration. Changing this forces a new Automanage Configuration to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Automanage Configuration should exist. Changing this forces a new Automanage Configuration to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Whether the status change alert is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? statusChangeAlertEnabled,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'antimalware':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationAntimalware,
            Map<String, dynamic>
          >(antimalware, (value) => value.toMap()),
      'automationAccountEnabled': ?automationAccountEnabled,
      'azureSecurityBaseline':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationAzureSecurityBaseline,
            Map<String, dynamic>
          >(azureSecurityBaseline, (value) => value.toMap()),
      'backup':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationBackup,
            Map<String, dynamic>
          >(backup, (value) => value.toMap()),
      'bootDiagnosticsEnabled': ?bootDiagnosticsEnabled,
      'defenderForCloudEnabled': ?defenderForCloudEnabled,
      'guestConfigurationEnabled': ?guestConfigurationEnabled,
      'location': ?location,
      'logAnalyticsEnabled': ?logAnalyticsEnabled,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'statusChangeAlertEnabled': ?statusChangeAlertEnabled,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      antimalware: pulumi.decodeOptionalObjectInput(
        map['antimalware'],
        ConfigurationAntimalware.fromMap,
      ),
      automationAccountEnabled: pulumi.decodeOptionalInput(
        map['automationAccountEnabled'],
        pulumi.decodeBool,
      ),
      azureSecurityBaseline: pulumi.decodeOptionalObjectInput(
        map['azureSecurityBaseline'],
        ConfigurationAzureSecurityBaseline.fromMap,
      ),
      backup: pulumi.decodeOptionalObjectInput(
        map['backup'],
        ConfigurationBackup.fromMap,
      ),
      bootDiagnosticsEnabled: pulumi.decodeOptionalInput(
        map['bootDiagnosticsEnabled'],
        pulumi.decodeBool,
      ),
      defenderForCloudEnabled: pulumi.decodeOptionalInput(
        map['defenderForCloudEnabled'],
        pulumi.decodeBool,
      ),
      guestConfigurationEnabled: pulumi.decodeOptionalInput(
        map['guestConfigurationEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logAnalyticsEnabled: pulumi.decodeOptionalInput(
        map['logAnalyticsEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      statusChangeAlertEnabled: pulumi.decodeOptionalInput(
        map['statusChangeAlertEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
