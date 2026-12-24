// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServerlessSecurityConfigIamFederationOption({
  /// Group attribute for this SAML integration.
  required final pulumi.Input<String> groupAttribute,

  /// User attribute for this SAML integration.
  required final pulumi.Input<String> userAttribute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupAttribute': groupAttribute,
      'userAttribute': userAttribute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupAttribute: pulumi.decodeInput(
        map['groupAttribute'],
        pulumi.decodeString,
      ),
      userAttribute: pulumi.decodeInput(
        map['userAttribute'],
        pulumi.decodeString,
      ),
    );
  }
}
