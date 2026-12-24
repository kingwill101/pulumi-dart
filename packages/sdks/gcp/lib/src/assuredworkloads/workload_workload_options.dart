// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkloadWorkloadOptions({
  /// Indicates type of KAJ enrollment for the workload. Currently, only specifiying KEY_ACCESS_TRANSPARENCY_OFF is implemented to not enroll in KAT-level KAJ enrollment for Regional Controls workloads. Possible values: KAJ_ENROLLMENT_TYPE_UNSPECIFIED, FULL_KAJ, EKM_ONLY, KEY_ACCESS_TRANSPARENCY_OFF
  final pulumi.Input<String?>? kajEnrollmentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kajEnrollmentType': ?kajEnrollmentType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kajEnrollmentType: pulumi.decodeOptionalInput(
        map['kajEnrollmentType'],
        pulumi.decodeString,
      ),
    );
  }
}
