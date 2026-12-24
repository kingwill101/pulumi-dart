// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_lifecycle_policy_document_rule.dart';

/// {@template pulumi_ecr_get_lifecycle_policy_document_get_lifecycle_policy_document_args_doc}
/// Arguments for getLifecyclePolicyDocument.
/// {@endtemplate}
/// {@macro pulumi_ecr_get_lifecycle_policy_document_get_lifecycle_policy_document_args_doc}
class const GetLifecyclePolicyDocumentArgs({
  required final pulumi.Input<List<GetLifecyclePolicyDocumentRule>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          pulumi.Input.mapInputValue<
            List<GetLifecyclePolicyDocumentRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  GetLifecyclePolicyDocumentRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLifecyclePolicyDocumentRule.fromMap,
        ),
      ),
    );
  }
}
