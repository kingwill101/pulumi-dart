// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionOriginOriginShield({
  /// Whether the distribution is enabled to accept end user requests for content.
  required final pulumi.Input<bool> enabled,

  /// AWS Region for Origin Shield. To specify a region, use the region code, not the region name. For example, specify the US East (Ohio) region as `us-east-2`.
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
