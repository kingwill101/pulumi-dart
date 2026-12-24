// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'max_age_rule.dart';
import 'max_count_rule.dart';

/// Definition of ApplicationVersionLifecycleConfig
class const ApplicationVersionLifecycleConfig({
  /// Specify a max age rule to restrict the length of time that application versions are retained for an application.
  final pulumi.Input<MaxAgeRule?>? maxAgeRule,

  /// Specify a max count rule to restrict the number of application versions that are retained for an application.
  final pulumi.Input<MaxCountRule?>? maxCountRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxAgeRule':
          ?pulumi.Input.mapOptionalInputValue<MaxAgeRule, Map<String, dynamic>>(
            maxAgeRule,
            (value) => value.toMap(),
          ),
      'maxCountRule':
          ?pulumi.Input.mapOptionalInputValue<
            MaxCountRule,
            Map<String, dynamic>
          >(maxCountRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxAgeRule: pulumi.decodeOptionalObjectInput(
        map['maxAgeRule'],
        MaxAgeRule.fromMap,
      ),
      maxCountRule: pulumi.decodeOptionalObjectInput(
        map['maxCountRule'],
        MaxCountRule.fromMap,
      ),
    );
  }
}
