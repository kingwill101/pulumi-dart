// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkloadSaaEnrollmentResponse({
  /// Indicates SAA enrollment setup error if any.
  final pulumi.Input<List<String>?>? setupErrors,

  /// Indicates SAA enrollment status of a given workload. Possible values: SETUP_STATE_UNSPECIFIED, STATUS_PENDING, STATUS_COMPLETE
  final pulumi.Input<String?>? setupStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'setupErrors': ?setupErrors,
      'setupStatus': ?setupStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      setupErrors: pulumi.decodeOptionalInput(
        map['setupErrors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      setupStatus: pulumi.decodeOptionalInput(
        map['setupStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
