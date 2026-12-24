// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApplicationConfigurationSqlApplicationConfigurationOutputDestinationSchema({
  /// Format of the records on the output stream. Valid values: `CSV`, `JSON`.
  required final pulumi.Input<String> recordFormatType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'recordFormatType': recordFormatType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recordFormatType: pulumi.decodeInput(
        map['recordFormatType'],
        pulumi.decodeString,
      ),
    );
  }
}
