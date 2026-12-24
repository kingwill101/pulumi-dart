// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_lifecycle_policy_document_rule.dart';

/// Result data returned by getLifecyclePolicyDocument.
class const GetLifecyclePolicyDocumentResult({
  /// The above arguments serialized as a standard JSON policy document.
  final String? json,
  final List<GetLifecyclePolicyDocumentRule>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'json': ?json,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLifecyclePolicyDocumentRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      json: pulumi.decodeOptional(map['json'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLifecyclePolicyDocumentRule.fromMap,
        ),
      ),
    );
  }
}
