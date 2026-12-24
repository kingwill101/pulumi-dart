// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_rule_response.dart';

/// Definition of S3KeyFilter
class const S3KeyFilterResponse({
  /// A list of containers for the key-value pair that defines the criteria for the filter rule.
  final pulumi.Input<List<FilterRuleResponse>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilterRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  FilterRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, FilterRuleResponse.fromMap),
      ),
    );
  }
}
