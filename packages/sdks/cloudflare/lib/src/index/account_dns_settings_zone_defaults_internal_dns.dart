// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountDnsSettingsZoneDefaultsInternalDns({
  /// The ID of the zone to fallback to.
  final pulumi.Input<String?>? referenceZoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'referenceZoneId': ?referenceZoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referenceZoneId: pulumi.decodeOptionalInput(
        map['referenceZoneId'],
        pulumi.decodeString,
      ),
    );
  }
}
