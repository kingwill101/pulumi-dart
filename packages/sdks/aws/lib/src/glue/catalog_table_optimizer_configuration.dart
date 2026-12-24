// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_table_optimizer_configuration_compaction_configuration.dart';
import 'catalog_table_optimizer_configuration_orphan_file_deletion_configuration.dart';
import 'catalog_table_optimizer_configuration_retention_configuration.dart';

class const CatalogTableOptimizerConfiguration({
  /// Configuration block for a compaction optimizer. See `compactionConfiguration` Block for additional details.
  final pulumi.Input<
    CatalogTableOptimizerConfigurationCompactionConfiguration?
  >?
  compactionConfiguration,

  /// Whether the table optimizer is enabled.
  required final pulumi.Input<bool> enabled,

  /// Configuration block for an orphan file deletion optimizer. See `orphanFileDeletionConfiguration` Block for additional details.
  final pulumi.Input<
    CatalogTableOptimizerConfigurationOrphanFileDeletionConfiguration?
  >?
  orphanFileDeletionConfiguration,

  /// Configuration block for a snapshot retention optimizer. See `retentionConfiguration` Block for additional details.
  final pulumi.Input<CatalogTableOptimizerConfigurationRetentionConfiguration?>?
  retentionConfiguration,

  /// ARN of the IAM role to use for the table optimizer.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compactionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogTableOptimizerConfigurationCompactionConfiguration,
            Map<String, dynamic>
          >(compactionConfiguration, (value) => value.toMap()),
      'enabled': enabled,
      'orphanFileDeletionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogTableOptimizerConfigurationOrphanFileDeletionConfiguration,
            Map<String, dynamic>
          >(orphanFileDeletionConfiguration, (value) => value.toMap()),
      'retentionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogTableOptimizerConfigurationRetentionConfiguration,
            Map<String, dynamic>
          >(retentionConfiguration, (value) => value.toMap()),
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compactionConfiguration: pulumi.decodeOptionalObjectInput(
        map['compactionConfiguration'],
        CatalogTableOptimizerConfigurationCompactionConfiguration.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      orphanFileDeletionConfiguration: pulumi.decodeOptionalObjectInput(
        map['orphanFileDeletionConfiguration'],
        CatalogTableOptimizerConfigurationOrphanFileDeletionConfiguration
            .fromMap,
      ),
      retentionConfiguration: pulumi.decodeOptionalObjectInput(
        map['retentionConfiguration'],
        CatalogTableOptimizerConfigurationRetentionConfiguration.fromMap,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
