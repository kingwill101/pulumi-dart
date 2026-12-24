// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFlexibleServerHighAvailability({
  /// The high availability mode of the PostgreSQL Flexible Server.
  required final pulumi.Input<String> mode,

  /// The availability zone of the standby Flexible Server.
  required final pulumi.Input<String> standbyAvailabilityZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': mode,
      'standbyAvailabilityZone': standbyAvailabilityZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      standbyAvailabilityZone: pulumi.decodeInput(
        map['standbyAvailabilityZone'],
        pulumi.decodeString,
      ),
    );
  }
}
