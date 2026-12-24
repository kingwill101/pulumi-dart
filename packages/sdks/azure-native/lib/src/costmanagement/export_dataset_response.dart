// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_dataset_configuration_response.dart';

/// The definition for data in the export.
class const ExportDatasetResponse({
  /// The export dataset configuration.
  final pulumi.Input<ExportDatasetConfigurationResponse?>? configuration,

  /// The granularity of rows in the export. Currently only 'Daily' is supported.
  final pulumi.Input<String?>? granularity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ExportDatasetConfigurationResponse,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'granularity': ?granularity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        ExportDatasetConfigurationResponse.fromMap,
      ),
      granularity: pulumi.decodeOptionalInput(
        map['granularity'],
        pulumi.decodeString,
      ),
    );
  }
}
