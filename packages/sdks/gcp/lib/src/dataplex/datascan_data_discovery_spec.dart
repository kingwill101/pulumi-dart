// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datascan_data_discovery_spec_bigquery_publishing_config.dart';
import 'datascan_data_discovery_spec_storage_config.dart';

class const DatascanDataDiscoverySpec({
  /// Configuration for metadata publishing.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataDiscoverySpecBigqueryPublishingConfig?>?
  bigqueryPublishingConfig,

  /// Configurations related to Cloud Storage as the data source.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataDiscoverySpecStorageConfig?>? storageConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryPublishingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataDiscoverySpecBigqueryPublishingConfig,
            Map<String, dynamic>
          >(bigqueryPublishingConfig, (value) => value.toMap()),
      'storageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataDiscoverySpecStorageConfig,
            Map<String, dynamic>
          >(storageConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryPublishingConfig: pulumi.decodeOptionalObjectInput(
        map['bigqueryPublishingConfig'],
        DatascanDataDiscoverySpecBigqueryPublishingConfig.fromMap,
      ),
      storageConfig: pulumi.decodeOptionalObjectInput(
        map['storageConfig'],
        DatascanDataDiscoverySpecStorageConfig.fromMap,
      ),
    );
  }
}
