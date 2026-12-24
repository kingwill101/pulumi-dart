// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxToolVersionToolConnectorSpecEndUserAuthConfigOauth2JwtBearerConfig({
  /// Client key value or parameter name to pass it through.
  required final pulumi.Input<String> clientKey,

  /// Issuer value or parameter name to pass it through.
  required final pulumi.Input<String> issuer,

  /// Subject value or parameter name to pass it through.
  required final pulumi.Input<String> subject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientKey': clientKey,
      'issuer': issuer,
      'subject': subject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientKey: pulumi.decodeInput(map['clientKey'], pulumi.decodeString),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
    );
  }
}
