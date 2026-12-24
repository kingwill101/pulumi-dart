// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSetLogicalTableMapSourceJoinInstructionRightJoinKeyProperty({
  required final pulumi.Input<bool> uniqueKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uniqueKey': uniqueKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uniqueKey: pulumi.decodeInput(map['uniqueKey'], pulumi.decodeBool),
    );
  }
}
