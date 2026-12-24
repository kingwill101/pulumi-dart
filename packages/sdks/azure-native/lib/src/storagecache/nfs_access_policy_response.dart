// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nfs_access_rule_response.dart';

/// A set of rules describing access policies applied to NFSv3 clients of the cache.
class const NfsAccessPolicyResponse({
  /// The set of rules describing client accesses allowed under this policy.
  required final pulumi.Input<List<NfsAccessRuleResponse>> accessRules,

  /// Name identifying this policy. Access Policy names are not case sensitive.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRules':
          pulumi.Input.mapInputValue<
            List<NfsAccessRuleResponse>,
            List<Map<String, dynamic>>
          >(
            accessRules,
            (value) =>
                pulumi.Input.encodeList<
                  NfsAccessRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRules: pulumi.decodeInput(
        map['accessRules'],
        (value) =>
            pulumi.decodeObjectList(value, NfsAccessRuleResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
