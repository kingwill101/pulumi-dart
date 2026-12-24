// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An Activity Log Alert rule condition that is met by comparing the field and value of an Activity Log event.
/// This condition must contain 'field' and either 'equals' or 'containsAny'.
class const AlertRuleLeafConditionResponse({
  /// The value of the event's field will be compared to the values in this array (case-insensitive) to determine if the condition is met.
  final pulumi.Input<List<String>?>? containsAny,

  /// The value of the event's field will be compared to this value (case-insensitive) to determine if the condition is met.
  final pulumi.Input<String?>? equals,

  /// The name of the Activity Log event's field that this condition will examine.
  /// The possible values for this field are (case-insensitive): 'resourceId', 'category', 'caller', 'level', 'operationName', 'resourceGroup', 'resourceProvider', 'status', 'subStatus', 'resourceType', or anything beginning with 'properties'.
  final pulumi.Input<String?>? field,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containsAny': ?containsAny,
      'equals': ?equals,
      'field': ?field,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containsAny: pulumi.decodeOptionalInput(
        map['containsAny'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      equals: pulumi.decodeOptionalInput(map['equals'], pulumi.decodeString),
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
    );
  }
}
