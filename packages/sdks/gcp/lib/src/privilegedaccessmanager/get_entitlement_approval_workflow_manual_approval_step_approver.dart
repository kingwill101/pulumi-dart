// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEntitlementApprovalWorkflowManualApprovalStepApprover({
  /// Users who are being allowed for the operation. Each entry should be a valid v1 IAM Principal Identifier. Format for these is documented at: https://cloud.google.com/iam/docs/principal-identifiers#v1
  required final pulumi.Input<List<String>> principals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'principals': principals};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principals: pulumi.decodeInput(
        map['principals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
