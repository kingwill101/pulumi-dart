// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// **Workload Certificate**: The membership-specific input for WorkloadCertificate feature.
class const MembershipSpecResponse({
  /// Specifies workload certificate management.
  required final pulumi.Input<String> certificateManagement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certificateManagement': certificateManagement};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateManagement: pulumi.decodeInput(
        map['certificateManagement'],
        pulumi.decodeString,
      ),
    );
  }
}
