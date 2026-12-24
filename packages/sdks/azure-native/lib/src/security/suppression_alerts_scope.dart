// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scope_element.dart';

class const SuppressionAlertsScope({
  /// All the conditions inside need to be true in order to suppress the alert
  required final pulumi.Input<List<ScopeElement>> allOf,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allOf':
          pulumi.Input.mapInputValue<
            List<ScopeElement>,
            List<Map<String, dynamic>>
          >(
            allOf,
            (value) =>
                pulumi.Input.encodeList<ScopeElement, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allOf: pulumi.decodeInput(
        map['allOf'],
        (value) => pulumi.decodeObjectList(value, ScopeElement.fromMap),
      ),
    );
  }
}
