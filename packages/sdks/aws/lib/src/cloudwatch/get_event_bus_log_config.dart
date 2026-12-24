// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEventBusLogConfig({
  /// Whether EventBridge include detailed event information in the records it generates.
  required final pulumi.Input<String> includeDetail,

  /// Level of logging detail to include.
  required final pulumi.Input<String> level,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'includeDetail': includeDetail, 'level': level};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeDetail: pulumi.decodeInput(
        map['includeDetail'],
        pulumi.decodeString,
      ),
      level: pulumi.decodeInput(map['level'], pulumi.decodeString),
    );
  }
}
