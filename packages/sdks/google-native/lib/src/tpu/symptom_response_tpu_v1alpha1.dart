// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Symptom instance.
class const SymptomResponseTpuV1alpha1({
  /// Timestamp when the Symptom is created.
  required final pulumi.Input<String> createTime,

  /// Detailed information of the current Symptom.
  required final pulumi.Input<String> details,

  /// Type of the Symptom.
  required final pulumi.Input<String> symptomType,

  /// A string used to uniquely distinguish a worker within a TPU node.
  required final pulumi.Input<String> workerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'details': details,
      'symptomType': symptomType,
      'workerId': workerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      details: pulumi.decodeInput(map['details'], pulumi.decodeString),
      symptomType: pulumi.decodeInput(map['symptomType'], pulumi.decodeString),
      workerId: pulumi.decodeInput(map['workerId'], pulumi.decodeString),
    );
  }
}
