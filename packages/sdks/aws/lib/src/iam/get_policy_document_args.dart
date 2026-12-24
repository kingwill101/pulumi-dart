// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_policy_document_statement.dart';

/// {@template pulumi_iam_get_policy_document_get_policy_document_args_doc}
/// Arguments for getPolicyDocument.
/// {@endtemplate}
/// {@macro pulumi_iam_get_policy_document_get_policy_document_args_doc}
class const GetPolicyDocumentArgs({
  final pulumi.Input<String?>? overrideJson,

  /// List of IAM policy documents that are merged together into the exported document. In merging, statements with non-blank `sid`s will override statements with the same `sid` from earlier documents in the list. Statements with non-blank `sid`s will also override statements with the same `sid` from `sourcePolicyDocuments`.  Non-overriding statements will be added to the exported document.
  final pulumi.Input<List<String>?>? overridePolicyDocuments,

  /// ID for the policy document.
  final pulumi.Input<String?>? policyId,
  final pulumi.Input<String?>? sourceJson,

  /// List of IAM policy documents that are merged together into the exported document. Statements defined in `sourcePolicyDocuments` must have unique `sid`s. Statements with the same `sid` from `overridePolicyDocuments` will override source statements.
  final pulumi.Input<List<String>?>? sourcePolicyDocuments,

  /// Configuration block for a policy statement. Detailed below.
  final pulumi.Input<List<GetPolicyDocumentStatement>?>? statements,

  /// IAM policy document version. Valid values are `2008-10-17` and `2012-10-17`. Defaults to `2012-10-17`. For more information, see the [AWS IAM User Guide](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_version.html).
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'overrideJson': ?overrideJson,
      'overridePolicyDocuments': ?overridePolicyDocuments,
      'policyId': ?policyId,
      'sourceJson': ?sourceJson,
      'sourcePolicyDocuments': ?sourcePolicyDocuments,
      'statements':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetPolicyDocumentStatement>,
            List<Map<String, dynamic>>
          >(
            statements,
            (value) =>
                pulumi.Input.encodeList<
                  GetPolicyDocumentStatement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      overrideJson: pulumi.decodeOptionalInput(
        map['overrideJson'],
        pulumi.decodeString,
      ),
      overridePolicyDocuments: pulumi.decodeOptionalInput(
        map['overridePolicyDocuments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      sourceJson: pulumi.decodeOptionalInput(
        map['sourceJson'],
        pulumi.decodeString,
      ),
      sourcePolicyDocuments: pulumi.decodeOptionalInput(
        map['sourcePolicyDocuments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      statements: pulumi.decodeOptionalInput(
        map['statements'],
        (value) =>
            pulumi.decodeObjectList(value, GetPolicyDocumentStatement.fromMap),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
