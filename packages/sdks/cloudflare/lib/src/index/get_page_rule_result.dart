// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPageRule.
class const GetPageRuleResult({
  /// The timestamp of when the Page Rule was created.
  final String? createdOn,

  /// Identifier.
  final String? id,

  /// The timestamp of when the Page Rule was last modified.
  final String? modifiedOn,

  /// Identifier.
  final String? pageruleId,

  /// The priority of the rule, used to define which Page Rule is processed
  /// over another. A higher number indicates a higher priority. For example,
  /// if you have a catch-all Page Rule (rule A: `/images/*`) but want a more
  /// specific Page Rule to take precedence (rule B: `/images/special/*`),
  /// specify a higher priority for rule B so it overrides rule A.
  final int? priority,

  /// The status of the Page Rule.
  /// Available values: "active", "disabled".
  final String? status,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': ?createdOn,
      'id': ?id,
      'modifiedOn': ?modifiedOn,
      'pageruleId': ?pageruleId,
      'priority': ?priority,
      'status': ?status,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      pageruleId: pulumi.decodeOptional(map['pageruleId'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
