// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RouteSourceDetailsResponse({
  /// Express Route Circuit identifier
  final pulumi.Input<String?>? circuit,

  /// Flag to indicate if the route learned from the primary device is active or passive
  final pulumi.Input<String?>? pri,

  /// Flag to indicate if the route learned from the secondary device is active or passive
  final pulumi.Input<String?>? sec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'circuit': ?circuit, 'pri': ?pri, 'sec': ?sec};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      circuit: pulumi.decodeOptionalInput(map['circuit'], pulumi.decodeString),
      pri: pulumi.decodeOptionalInput(map['pri'], pulumi.decodeString),
      sec: pulumi.decodeOptionalInput(map['sec'], pulumi.decodeString),
    );
  }
}
