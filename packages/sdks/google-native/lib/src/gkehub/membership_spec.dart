// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'membership_spec_certificate_management.dart';

/// **Workload Certificate**: The membership-specific input for WorkloadCertificate feature.
class const MembershipSpec({
  /// Specifies workload certificate management.
  final pulumi.Input<MembershipSpecCertificateManagement?>?
  certificateManagement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateManagement':
          ?pulumi.Input.mapOptionalInputValue<
            MembershipSpecCertificateManagement,
            String
          >(certificateManagement, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateManagement: pulumi.decodeEnumOptionalInput(
        map['certificateManagement'],
        MembershipSpecCertificateManagement.fromValue,
      ),
    );
  }
}
