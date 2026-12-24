// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServerlessSecurityConfigSamlOption({
  /// Group attribute for this SAML integration.
  required final pulumi.Input<String> groupAttribute,

  /// XML IdP metadata file generated from your identity provider.
  required final pulumi.Input<String> metadata,

  /// Session timeout, in minutes. Minimum is 5 minutes and maximum is 720 minutes (12 hours). Default is 60 minutes.
  required final pulumi.Input<int> sessionTimeout,

  /// User attribute for this SAML integration.
  required final pulumi.Input<String> userAttribute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupAttribute': groupAttribute,
      'metadata': metadata,
      'sessionTimeout': sessionTimeout,
      'userAttribute': userAttribute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupAttribute: pulumi.decodeInput(
        map['groupAttribute'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeInput(map['metadata'], pulumi.decodeString),
      sessionTimeout: pulumi.decodeInput(
        map['sessionTimeout'],
        pulumi.decodeInt,
      ),
      userAttribute: pulumi.decodeInput(
        map['userAttribute'],
        pulumi.decodeString,
      ),
    );
  }
}
