// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_collection_rule_data_sources_log_file_settings.dart';

class const DataCollectionRuleDataSourcesLogFile({
  /// Specifies a list of file patterns where the log files are located. For example, `C:\\JavaLogs\\*.log`.
  required final pulumi.Input<List<String>> filePatterns,

  /// The data format of the log files. Possible values are `text` and `json`.
  required final pulumi.Input<String> format,

  /// The name which should be used for this data source. This name should be unique across all data sources regardless of type within the Data Collection Rule.
  required final pulumi.Input<String> name,

  /// A `settings` block as defined below.
  final pulumi.Input<DataCollectionRuleDataSourcesLogFileSettings?>? settings,

  /// Specifies a list of streams that this data source will be sent to. A stream indicates what schema will be used for this data and usually what table in Log Analytics the data will be sent to. Possible value should be custom stream names.
  required final pulumi.Input<List<String>> streams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filePatterns': filePatterns,
      'format': format,
      'name': name,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            DataCollectionRuleDataSourcesLogFileSettings,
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
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        DataCollectionRuleDataSourcesLogFileSettings.fromMap,
      ),
      streams: pulumi.decodeInput(
        map['streams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
