// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRecordsResourceRecordSetAliasTarget({
  /// Target DNS name.
  required final pulumi.Input<String> dnsName,

  /// Whether an alias resource record set inherits the health of the referenced AWS resource.
  required final pulumi.Input<bool> evaluateTargetHealth,

  /// Target hosted zone ID.
  required final pulumi.Input<String> hostedZoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsName': dnsName,
      'evaluateTargetHealth': evaluateTargetHealth,
      'hostedZoneId': hostedZoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsName: pulumi.decodeInput(map['dnsName'], pulumi.decodeString),
      evaluateTargetHealth: pulumi.decodeInput(
        map['evaluateTargetHealth'],
        pulumi.decodeBool,
      ),
      hostedZoneId: pulumi.decodeInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
    );
  }
}
