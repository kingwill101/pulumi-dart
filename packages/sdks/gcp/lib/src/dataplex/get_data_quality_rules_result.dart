// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_quality_rules_rule.dart';

/// Result data returned by getDataQualityRules.
class const GetDataQualityRulesResult({
  final String? dataScanId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,

  /// (Computed) The list of generated data quality rules. For more details, please see the datascan page.
  final List<GetDataQualityRulesRule>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataScanId': ?dataScanId,
      'id': ?id,
      'location': ?location,
      'project': ?project,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataQualityRulesRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataScanId: pulumi.decodeOptional(map['dataScanId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, GetDataQualityRulesRule.fromMap),
      ),
    );
  }
}
