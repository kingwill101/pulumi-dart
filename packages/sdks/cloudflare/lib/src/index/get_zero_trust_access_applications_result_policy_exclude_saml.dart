// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyExcludeSaml({
  /// The name of the SAML attribute.
  required final pulumi.Input<String> attributeName,

  /// The SAML attribute value to look for.
  required final pulumi.Input<String> attributeValue,

  /// The ID of your SAML identity provider.
  required final pulumi.Input<String> identityProviderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeName': attributeName,
      'attributeValue': attributeValue,
      'identityProviderId': identityProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeName: pulumi.decodeInput(
        map['attributeName'],
        pulumi.decodeString,
      ),
      attributeValue: pulumi.decodeInput(
        map['attributeValue'],
        pulumi.decodeString,
      ),
      identityProviderId: pulumi.decodeInput(
        map['identityProviderId'],
        pulumi.decodeString,
      ),
    );
  }
}
