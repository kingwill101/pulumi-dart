// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetCertificateConfiguration({
  /// Whether a TLS/SSL certificate is generated for a fleet. Valid values are `DISABLED` and `GENERATED`. Default value is `DISABLED`.
  final pulumi.Input<String?>? certificateType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certificateType': ?certificateType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateType: pulumi.decodeOptionalInput(
        map['certificateType'],
        pulumi.decodeString,
      ),
    );
  }
}
