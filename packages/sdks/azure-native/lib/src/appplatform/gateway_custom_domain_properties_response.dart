// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of custom domain for Spring Cloud Gateway
class const GatewayCustomDomainPropertiesResponse({
  /// The thumbprint of bound certificate.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'thumbprint': ?thumbprint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
