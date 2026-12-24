// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_collection_rule_data_source_log_file_setting.dart';

class const GetDataCollectionRuleDataSourceLogFile({
  /// Specifies a list of file patterns where the log files are located. For example, `C:\\JavaLogs\\*.log`.
  required final pulumi.Input<List<String>> filePatterns,

  /// The data format of the log files. possible value is `text`.
  required final pulumi.Input<String> format,

  /// Specifies the name of the Data Collection Rule.
  required final pulumi.Input<String> name,

  /// A `settings` block as defined below.
  required final pulumi.Input<
    List<GetDataCollectionRuleDataSourceLogFileSetting>
  >
  settings,

  /// Specifies a list of streams that this data source will be sent to. A stream indicates what schema will be used for this data and usually what table in Log Analytics the data will be sent to.
  required final pulumi.Input<List<String>> streams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filePatterns': filePatterns,
      'format': format,
      'name': name,
      'settings':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleDataSourceLogFileSetting>,
            List<Map<String, dynamic>>
          >(
            settings,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleDataSourceLogFileSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      settings: pulumi.decodeInput(
        map['settings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDataSourceLogFileSetting.fromMap,
        ),
      ),
      streams: pulumi.decodeInput(
        map['streams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
