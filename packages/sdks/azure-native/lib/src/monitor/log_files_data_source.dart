// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_files_data_source_settings.dart';

/// Definition of which custom log files will be collected by this data collection rule
class const LogFilesDataSource({
  /// File Patterns where the log files are located
  required final pulumi.Input<List<String>> filePatterns,

  /// The data format of the log files
  required final pulumi.Input<dynamic> format,

  /// A friendly name for the data source.
  /// This name should be unique across all data sources (regardless of type) within the data collection rule.
  final pulumi.Input<String?>? name,

  /// The log files specific settings.
  final pulumi.Input<LogFilesDataSourceSettings?>? settings,

  /// List of streams that this data source will be sent to.
  /// A stream indicates what schema will be used for this data source
  required final pulumi.Input<List<String>> streams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filePatterns': filePatterns,
      'format': format,
      'name': ?name,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            LogFilesDataSourceSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'streams': streams,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filePatterns: pulumi.decodeInput(
        map['filePatterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      format: pulumi.decodeInput(map['format'], (value) => value),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        LogFilesDataSourceSettings.fromMap,
      ),
      streams: pulumi.decodeInput(
        map['streams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
