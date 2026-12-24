// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The data masking policy that is used to specify data masking rule.
class const DataMaskingPolicyResponse({
  /// A predefined masking expression.
  required final pulumi.Input<String> predefinedExpression,

  /// The name of the BigQuery routine that contains the custom masking routine, in the format of `projects/{project_number}/datasets/{dataset_id}/routines/{routine_id}`.
  required final pulumi.Input<String> routine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predefinedExpression': predefinedExpression,
      'routine': routine,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      predefinedExpression: pulumi.decodeInput(
        map['predefinedExpression'],
        pulumi.decodeString,
      ),
      routine: pulumi.decodeInput(map['routine'], pulumi.decodeString),
    );
  }
}
