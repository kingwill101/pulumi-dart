// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_table_optimizer_configuration_orphan_file_deletion_configuration_iceberg_configuration.dart';

class const CatalogTableOptimizerConfigurationOrphanFileDeletionConfiguration({
  /// Configuration for an Iceberg orphan file deletion optimizer. See `configuration.orphan_file_deletion_configuration.iceberg_configuration` Block for additional details.
  final pulumi.Input<
    CatalogTableOptimizerConfigurationOrphanFileDeletionConfigurationIcebergConfiguration?
  >?
  icebergConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'icebergConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogTableOptimizerConfigurationOrphanFileDeletionConfigurationIcebergConfiguration,
            Map<String, dynamic>
          >(icebergConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      icebergConfiguration: pulumi.decodeOptionalObjectInput(
        map['icebergConfiguration'],
        CatalogTableOptimizerConfigurationOrphanFileDeletionConfigurationIcebergConfiguration
            .fromMap,
      ),
    );
  }
}
