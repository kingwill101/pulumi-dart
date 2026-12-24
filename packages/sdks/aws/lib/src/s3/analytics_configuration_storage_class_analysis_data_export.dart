// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_configuration_storage_class_analysis_data_export_destination.dart';

class const AnalyticsConfigurationStorageClassAnalysisDataExport({
  /// Destination for the exported analytics data (documented below).
  required final pulumi.Input<
    AnalyticsConfigurationStorageClassAnalysisDataExportDestination
  >
  destination,

  /// Schema version of exported analytics data. Allowed values: `V_1`. Default value: `V_1`.
  final pulumi.Input<String?>? outputSchemaVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          pulumi.Input.mapInputValue<
            AnalyticsConfigurationStorageClassAnalysisDataExportDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'outputSchemaVersion': ?outputSchemaVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeObjectInput(
        map['destination'],
        AnalyticsConfigurationStorageClassAnalysisDataExportDestination.fromMap,
      ),
      outputSchemaVersion: pulumi.decodeOptionalInput(
        map['outputSchemaVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
