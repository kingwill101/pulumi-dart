// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_table_optimizer_configuration_retention_configuration_iceberg_configuration.dart';

class const CatalogTableOptimizerConfigurationRetentionConfiguration({
  /// Configuration for an Iceberg snapshot retention optimizer. See `configuration.retention_configuration.iceberg_configuration` Block for additional details.
  final pulumi.Input<
    CatalogTableOptimizerConfigurationRetentionConfigurationIcebergConfiguration?
  >?
  icebergConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'icebergConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CatalogTableOptimizerConfigurationRetentionConfigurationIcebergConfiguration,
            Map<String, dynamic>
          >(icebergConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      icebergConfiguration: pulumi.decodeOptionalObjectInput(
        map['icebergConfiguration'],
        CatalogTableOptimizerConfigurationRetentionConfigurationIcebergConfiguration
            .fromMap,
      ),
    );
  }
}
