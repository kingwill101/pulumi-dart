// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A TextAnnotation specifies a text range that includes sensitive information.
class const SensitiveTextAnnotationResponse({
  /// Maps from a resource slice. For example, FHIR resource field path to a set of sensitive text findings. For example, Appointment.Narrative text1 --&gt; {findings_1, findings_2, findings_3}
  required final pulumi.Input<Map<String, String>> details,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'details': details};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeInput(
        map['details'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
