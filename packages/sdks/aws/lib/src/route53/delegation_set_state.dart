// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DelegationSet resources.
class const DelegationSetState({
  /// ARN of the Delegation Set.
  final pulumi.Input<String?>? arn,

  /// A list of authoritative name servers for the hosted zone
  /// (effectively a list of NS records).
  final pulumi.Input<List<String>?>? nameServers,

  /// This is a reference name used in Caller Reference
  /// (helpful for identifying single delegation set amongst others)
  final pulumi.Input<String?>? referenceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'nameServers': ?nameServers,
      'referenceName': ?referenceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      nameServers: pulumi.decodeOptionalInput(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      referenceName: pulumi.decodeOptionalInput(
        map['referenceName'],
        pulumi.decodeString,
      ),
    );
  }
}
