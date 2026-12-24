// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventBusLogConfig({
  /// Whether EventBridge include detailed event information in the records it generates. Valid values are `NONE` and `FULL`.
  final pulumi.Input<String?>? includeDetail,

  /// Level of logging detail to include. Valid values are `OFF`, `ERROR`, `INFO`, and `TRACE`.
  final pulumi.Input<String?>? level,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'includeDetail': ?includeDetail, 'level': ?level};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeDetail: pulumi.decodeOptionalInput(
        map['includeDetail'],
        pulumi.decodeString,
      ),
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
    );
  }
}
