// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceGroupPolicyAssignmentResourceSelectorSelector({
  final pulumi.Input<List<String>?>? ins,
  required final pulumi.Input<String> kind,
  final pulumi.Input<List<String>?>? notIns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ins': ?ins, 'kind': kind, 'notIns': ?notIns};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ins: pulumi.decodeOptionalInput(
        map['ins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      notIns: pulumi.decodeOptionalInput(
        map['notIns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
