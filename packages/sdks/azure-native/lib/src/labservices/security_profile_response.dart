// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The lab security profile.
class const SecurityProfileResponse({
  /// Whether any user or only specified users can register to a lab.
  final pulumi.Input<String?>? openAccess,

  /// The registration code for the lab.
  required final pulumi.Input<String> registrationCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'openAccess': ?openAccess,
      'registrationCode': registrationCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      openAccess: pulumi.decodeOptionalInput(
        map['openAccess'],
        pulumi.decodeString,
      ),
      registrationCode: pulumi.decodeInput(
        map['registrationCode'],
        pulumi.decodeString,
      ),
    );
  }
}
