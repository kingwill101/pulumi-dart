// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AppliedLicense holds the license data returned by adaptation module report.
class const AppliedLicenseResponseVmmigrationV1alpha1({
  /// The OS license returned from the adaptation module's report.
  required final pulumi.Input<String> osLicense,

  /// The license type that was used in OS adaptation.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'osLicense': osLicense, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      osLicense: pulumi.decodeInput(map['osLicense'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
