// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Text settings
class const LogFileSettingsResponseText({
  /// One of the supported timestamp formats
  required final pulumi.Input<String> recordStartTimestampFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recordStartTimestampFormat': recordStartTimestampFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recordStartTimestampFormat: pulumi.decodeInput(
        map['recordStartTimestampFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
