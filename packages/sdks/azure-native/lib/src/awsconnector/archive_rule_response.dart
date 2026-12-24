// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_response.dart';

/// Definition of ArchiveRule
class const ArchiveRuleResponse({
  /// Property filter
  final pulumi.Input<List<FilterResponse>?>? filter,

  /// The archive rule name
  final pulumi.Input<String?>? ruleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilterResponse>,
            List<Map<String, dynamic>>
          >(
            filter,
            (value) =>
                pulumi.Input.encodeList<FilterResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'ruleName': ?ruleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(
        map['filter'],
        (value) => pulumi.decodeObjectList(value, FilterResponse.fromMap),
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
    );
  }
}
