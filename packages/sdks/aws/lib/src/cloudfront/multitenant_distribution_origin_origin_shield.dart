// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultitenantDistributionOriginOriginShield({
  /// Whether Origin Shield is enabled.
  required final pulumi.Input<bool> enabled,

  /// AWS Region for Origin Shield. Required when `enabled` is `true`.
  final pulumi.Input<String?>? originShieldRegion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'originShieldRegion': ?originShieldRegion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      originShieldRegion: pulumi.decodeOptionalInput(
        map['originShieldRegion'],
        pulumi.decodeString,
      ),
    );
  }
}
