// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedZoneReverseLookupConfigDnsV1beta2({
  final pulumi.Input<String?>? kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kind': ?kind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
    );
  }
}
