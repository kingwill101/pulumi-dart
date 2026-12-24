// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of LegacyS3Origin
class const LegacyS3OriginResponse({
  /// Property dnsName
  final pulumi.Input<String?>? dnsName,

  /// Property originAccessIdentity
  final pulumi.Input<String?>? originAccessIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsName': ?dnsName,
      'originAccessIdentity': ?originAccessIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      originAccessIdentity: pulumi.decodeOptionalInput(
        map['originAccessIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
