// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZoneAuthoritativeNameservers({
  /// Authoritative Hetzner nameservers assigned to the Zone.
  final pulumi.Input<List<String>?>? assigneds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'assigneds': ?assigneds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assigneds: pulumi.decodeOptionalInput(
        map['assigneds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
