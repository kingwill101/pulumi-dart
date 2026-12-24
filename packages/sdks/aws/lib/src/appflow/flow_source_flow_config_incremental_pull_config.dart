// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowSourceFlowConfigIncrementalPullConfig({
  /// Field that specifies the date time or timestamp field as the criteria to use when importing incremental records from the source.
  final pulumi.Input<String?>? datetimeTypeFieldName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'datetimeTypeFieldName': ?datetimeTypeFieldName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datetimeTypeFieldName: pulumi.decodeOptionalInput(
        map['datetimeTypeFieldName'],
        pulumi.decodeString,
      ),
    );
  }
}
