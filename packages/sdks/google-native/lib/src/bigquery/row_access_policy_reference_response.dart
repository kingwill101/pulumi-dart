// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RowAccessPolicyReferenceResponse({
  /// The ID of the dataset containing this row access policy.
  required final pulumi.Input<String> datasetId,

  /// The ID of the row access policy. The ID must contain only letters (a-z, A-Z), numbers (0-9), or underscores (_). The maximum length is 256 characters.
  required final pulumi.Input<String> policyId,

  /// The ID of the project containing this row access policy.
  required final pulumi.Input<String> project,

  /// The ID of the table containing this row access policy.
  required final pulumi.Input<String> tableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': datasetId,
      'policyId': policyId,
      'project': project,
      'tableId': tableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      tableId: pulumi.decodeInput(map['tableId'], pulumi.decodeString),
    );
  }
}
