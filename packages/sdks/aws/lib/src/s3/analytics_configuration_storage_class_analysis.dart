// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_configuration_storage_class_analysis_data_export.dart';

class const AnalyticsConfigurationStorageClassAnalysis({
  /// Data export configuration (documented below).
  required final pulumi.Input<
    AnalyticsConfigurationStorageClassAnalysisDataExport
  >
  dataExport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataExport':
          pulumi.Input.mapInputValue<
            AnalyticsConfigurationStorageClassAnalysisDataExport,
            Map<String, dynamic>
          >(dataExport, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataExport: pulumi.decodeObjectInput(
        map['dataExport'],
        AnalyticsConfigurationStorageClassAnalysisDataExport.fromMap,
      ),
    );
  }
}
