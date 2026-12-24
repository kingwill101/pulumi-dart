// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'centralization_rule_for_organization_rule_destination_destination_logs_configuration_backup_configuration.dart';
import 'centralization_rule_for_organization_rule_destination_destination_logs_configuration_log_group_name_configuration.dart';
import 'centralization_rule_for_organization_rule_destination_destination_logs_configuration_logs_encryption_configuration.dart';
import 'centralization_rule_for_organization_rule_destination_destination_logs_configuration_tag_propagation_configuration.dart';

class const CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfiguration({
  /// Configuration block for backup settings. See `destination_logs_configuration.backup_configuration` Block below.
  final pulumi.Input<
    CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfigurationBackupConfiguration?
  >?
  backupConfiguration,

  /// Configuration block for a naming pattern for destination log groups created during centralization. See `logGroupNameConfiguration` Block below.
  final pulumi.Input<
    CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfigurationLogGroupNameConfiguration?
  >?
  logGroupNameConfiguration,

  /// Configuration block for logs encryption settings. See `logsEncryptionConfiguration` Block below.
  final pulumi.Input<
    CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfigurationLogsEncryptionConfiguration?
  >?
  logsEncryptionConfiguration,

  /// Configuration block for propagating source resource tags to centralized destination log groups. See `tagPropagationConfiguration` Block below.
  final pulumi.Input<
    CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfigurationTagPropagationConfiguration?
  >?
  tagPropagationConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfigurationBackupConfiguration,
            Map<String, dynamic>
          >(backupConfiguration, (value) => value.toMap()),
      'logGroupNameConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfigurationLogGroupNameConfiguration,
            Map<String, dynamic>
          >(logGroupNameConfiguration, (value) => value.toMap()),
      'logsEncryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfigurationLogsEncryptionConfiguration,
            Map<String, dynamic>
          >(logsEncryptionConfiguration, (value) => value.toMap()),
      'tagPropagationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfigurationTagPropagationConfiguration,
            Map<String, dynamic>
          >(tagPropagationConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupConfiguration: pulumi.decodeOptionalObjectInput(
        map['backupConfiguration'],
        CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfigurationBackupConfiguration
            .fromMap,
      ),
      logGroupNameConfiguration: pulumi.decodeOptionalObjectInput(
        map['logGroupNameConfiguration'],
        CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfigurationLogGroupNameConfiguration
            .fromMap,
      ),
      logsEncryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['logsEncryptionConfiguration'],
        CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfigurationLogsEncryptionConfiguration
            .fromMap,
      ),
      tagPropagationConfiguration: pulumi.decodeOptionalObjectInput(
        map['tagPropagationConfiguration'],
        CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfigurationTagPropagationConfiguration
            .fromMap,
      ),
    );
  }
}
