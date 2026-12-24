// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccountDnsSettingsZoneDefaultsInternalDns({
  /// The ID of the zone to fallback to.
  required final pulumi.Input<String> referenceZoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'referenceZoneId': referenceZoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referenceZoneId: pulumi.decodeInput(
        map['referenceZoneId'],
        pulumi.decodeString,
      ),
    );
  }
}
