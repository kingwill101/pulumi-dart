// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_default_access_policy_access_rule.dart';

class const CacheDefaultAccessPolicy({
  /// One or more `accessRule` blocks (up to three) as defined above.
  required final pulumi.Input<List<CacheDefaultAccessPolicyAccessRule>>
  accessRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRules':
          pulumi.Input.mapInputValue<
            List<CacheDefaultAccessPolicyAccessRule>,
            List<Map<String, dynamic>>
          >(
            accessRules,
            (value) =>
                pulumi.Input.encodeList<
                  CacheDefaultAccessPolicyAccessRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRules: pulumi.decodeInput(
        map['accessRules'],
        (value) => pulumi.decodeObjectList(
          value,
          CacheDefaultAccessPolicyAccessRule.fromMap,
        ),
      ),
    );
  }
}
