// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule.dart';

/// Definition of LifecycleConfiguration
class const LifecycleConfiguration({
  /// A lifecycle rule for individual objects in an Amazon S3 bucket.
  final pulumi.Input<List<Rule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<Rule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) => pulumi.Input.encodeList<Rule, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, Rule.fromMap),
      ),
    );
  }
}
