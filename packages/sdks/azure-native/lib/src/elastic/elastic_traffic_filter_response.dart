// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_traffic_filter_rule_response.dart';

/// Elastic traffic filter object
class const ElasticTrafficFilterResponse({
  /// Description of the elastic filter
  final pulumi.Input<String?>? description,

  /// Id of the elastic filter
  final pulumi.Input<String?>? id,

  /// IncludeByDefault for the elastic filter
  final pulumi.Input<bool?>? includeByDefault,

  /// Name of the elastic filter
  final pulumi.Input<String?>? name,

  /// Region of the elastic filter
  final pulumi.Input<String?>? region,

  /// Rules in the elastic filter
  final pulumi.Input<List<ElasticTrafficFilterRuleResponse>?>? rules,

  /// Type of the elastic filter
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'id': ?id,
      'includeByDefault': ?includeByDefault,
      'name': ?name,
      'region': ?region,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ElasticTrafficFilterRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  ElasticTrafficFilterRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      includeByDefault: pulumi.decodeOptionalInput(
        map['includeByDefault'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          ElasticTrafficFilterRuleResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
