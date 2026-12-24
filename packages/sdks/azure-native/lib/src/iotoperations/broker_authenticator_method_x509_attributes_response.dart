// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// BrokerAuthenticatorMethodX509Attributes properties.
class const BrokerAuthenticatorMethodX509AttributesResponse({
  /// Attributes object.
  required final pulumi.Input<Map<String, String>> attributes,

  /// Subject of the X509 attribute.
  required final pulumi.Input<String> subject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attributes': attributes, 'subject': subject};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeInput(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
    );
  }
}
