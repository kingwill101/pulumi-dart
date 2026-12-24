// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2VmSymptom({
  /// (Output)
  /// Timestamp when the Symptom is created.
  final pulumi.Input<String?>? createTime,

  /// (Output)
  /// Detailed information of the current Symptom.
  final pulumi.Input<String?>? details,

  /// (Output)
  /// Type of the Symptom.
  final pulumi.Input<String?>? symptomType,

  /// (Output)
  /// A string used to uniquely distinguish a worker within a TPU node.
  final pulumi.Input<String?>? workerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'details': ?details,
      'symptomType': ?symptomType,
      'workerId': ?workerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeOptionalInput(map['details'], pulumi.decodeString),
      symptomType: pulumi.decodeOptionalInput(
        map['symptomType'],
        pulumi.decodeString,
      ),
      workerId: pulumi.decodeOptionalInput(
        map['workerId'],
        pulumi.decodeString,
      ),
    );
  }
}
