// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_table_optimizer_configuration_compaction_configuration_iceberg_configuration.dart';

class const CatalogTableOptimizerConfigurationCompactionConfiguration({
  /// Configuration for an Iceberg compaction optimizer. See `configuration.compaction_configuration.iceberg_configuration` Block for additional details.
  final pulumi.Input<
    CatalogTableOptimizerConfigurationCompactionConfigurationIcebergConfiguration?
  >?
  icebergConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'icebergConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogTableOptimizerConfigurationCompactionConfigurationIcebergConfiguration,
            Map<String, dynamic>
          >(icebergConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      icebergConfiguration: pulumi.decodeOptionalObjectInput(
        map['icebergConfiguration'],
        CatalogTableOptimizerConfigurationCompactionConfigurationIcebergConfiguration
            .fromMap,
      ),
    );
  }
}
