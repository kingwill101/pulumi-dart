// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_file_settings_text.dart';

/// The log files specific settings.
class const LogFilesDataSourceSettings({
  /// Text settings
  final pulumi.Input<LogFileSettingsText?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'text':
          ?pulumi.Input.mapOptionalInputValue<
            LogFileSettingsText,
            Map<String, dynamic>
          >(text, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      text: pulumi.decodeOptionalObjectInput(
        map['text'],
        LogFileSettingsText.fromMap,
      ),
    );
  }
}
