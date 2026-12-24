// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering HostedZoneDnsSec resources.
class const HostedZoneDnsSecState({
  /// Identifier of the Route 53 Hosted Zone.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? hostedZoneId,

  /// Hosted Zone signing status. Valid values: `SIGNING`, `NOT_SIGNING`. Defaults to `SIGNING`.
  final pulumi.Input<String?>? signingStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostedZoneId': ?hostedZoneId,
      'signingStatus': ?signingStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostedZoneId: pulumi.decodeOptionalInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      signingStatus: pulumi.decodeOptionalInput(
        map['signingStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
