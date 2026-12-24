// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'insights_report_config_object_metadata_report_options_storage_destination_options.dart';
import 'insights_report_config_object_metadata_report_options_storage_filters.dart';

class const InsightsReportConfigObjectMetadataReportOptions({
  /// The metadata fields included in an inventory report.
  required final pulumi.Input<List<String>> metadataFields,

  /// Options for where the inventory reports are stored.
  /// Structure is documented below.
  required final pulumi.Input<
    InsightsReportConfigObjectMetadataReportOptionsStorageDestinationOptions
  >
  storageDestinationOptions,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    InsightsReportConfigObjectMetadataReportOptionsStorageFilters?
  >?
  storageFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataFields': metadataFields,
      'storageDestinationOptions':
          pulumi.Input.mapInputValue<
            InsightsReportConfigObjectMetadataReportOptionsStorageDestinationOptions,
            Map<String, dynamic>
          >(storageDestinationOptions, (value) => value.toMap()),
      'storageFilters':
          ?pulumi.Input.mapOptionalInputValue<
            InsightsReportConfigObjectMetadataReportOptionsStorageFilters,
            Map<String, dynamic>
          >(storageFilters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataFields: pulumi.decodeInput(
        map['metadataFields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageDestinationOptions: pulumi.decodeObjectInput(
        map['storageDestinationOptions'],
        InsightsReportConfigObjectMetadataReportOptionsStorageDestinationOptions
            .fromMap,
      ),
      storageFilters: pulumi.decodeOptionalObjectInput(
        map['storageFilters'],
        InsightsReportConfigObjectMetadataReportOptionsStorageFilters.fromMap,
      ),
    );
  }
}
