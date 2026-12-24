// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AADProperties({
  final pulumi.Input<String?>? audience,
  final pulumi.Input<String?>? authority,
  final pulumi.Input<String?>? servicePrincipalClientId,
  final pulumi.Input<String?>? servicePrincipalObjectId,
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': ?audience,
      'authority': ?authority,
      'servicePrincipalClientId': ?servicePrincipalClientId,
      'servicePrincipalObjectId': ?servicePrincipalObjectId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      authority: pulumi.decodeOptionalInput(
        map['authority'],
        pulumi.decodeString,
      ),
      servicePrincipalClientId: pulumi.decodeOptionalInput(
        map['servicePrincipalClientId'],
        pulumi.decodeString,
      ),
      servicePrincipalObjectId: pulumi.decodeOptionalInput(
        map['servicePrincipalObjectId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
