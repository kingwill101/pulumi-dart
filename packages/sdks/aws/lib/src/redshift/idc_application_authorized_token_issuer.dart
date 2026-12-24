// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IdcApplicationAuthorizedTokenIssuer({
  /// List of audiences for the authorized token issuer for integrating Amazon Redshift with IDC Identity Center.
  final pulumi.Input<List<String>?>? authorizedAudiencesLists,

  /// ARN for the authorized token issuer for integrating Amazon Redshift with IDC Identity Center.
  final pulumi.Input<String?>? trustedTokenIssuerArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedAudiencesLists': ?authorizedAudiencesLists,
      'trustedTokenIssuerArn': ?trustedTokenIssuerArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedAudiencesLists: pulumi.decodeOptionalInput(
        map['authorizedAudiencesLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trustedTokenIssuerArn: pulumi.decodeOptionalInput(
        map['trustedTokenIssuerArn'],
        pulumi.decodeString,
      ),
    );
  }
}
