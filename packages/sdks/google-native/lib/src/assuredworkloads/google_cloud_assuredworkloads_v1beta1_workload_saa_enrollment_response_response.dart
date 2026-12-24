// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Signed Access Approvals (SAA) enrollment response.
class const GoogleCloudAssuredworkloadsV1beta1WorkloadSaaEnrollmentResponseResponse({
  /// Indicates SAA enrollment setup error if any.
  required final pulumi.Input<List<String>> setupErrors,

  /// Indicates SAA enrollment status of a given workload.
  required final pulumi.Input<String> setupStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'setupErrors': setupErrors,
      'setupStatus': setupStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      setupErrors: pulumi.decodeInput(
        map['setupErrors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      setupStatus: pulumi.decodeInput(map['setupStatus'], pulumi.decodeString),
    );
  }
}
