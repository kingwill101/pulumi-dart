// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationAccountPartnerBusinessIdentity({
  /// The authenticating body that provides unique business identities to organizations.
  required final pulumi.Input<String> qualifier,

  /// The value that identifies the documents that your logic apps receive.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'qualifier': qualifier, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      qualifier: pulumi.decodeInput(map['qualifier'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
