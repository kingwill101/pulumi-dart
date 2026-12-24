// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOriginCaCertificateFilter({
  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString));
  }
}
