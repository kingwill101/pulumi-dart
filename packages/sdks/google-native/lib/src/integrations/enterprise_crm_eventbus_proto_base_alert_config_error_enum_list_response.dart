// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// List of error enums for alerts.
class const EnterpriseCrmEventbusProtoBaseAlertConfigErrorEnumListResponse({
  required final pulumi.Input<List<String>> enumStrings,
  required final pulumi.Input<String> filterType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enumStrings': enumStrings,
      'filterType': filterType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enumStrings: pulumi.decodeInput(
        map['enumStrings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filterType: pulumi.decodeInput(map['filterType'], pulumi.decodeString),
    );
  }
}
