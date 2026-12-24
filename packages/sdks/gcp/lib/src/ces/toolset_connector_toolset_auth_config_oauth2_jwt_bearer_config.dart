// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolsetConnectorToolsetAuthConfigOauth2JwtBearerConfig({
  /// Client parameter name to pass through.
  /// Must be in the format '$context.variables.&lt;name_of_variable&gt;'.
  required final pulumi.Input<String> clientKey,

  /// Issuer parameter name to pass through.
  /// Must be in the format '$context.variables.&lt;name_of_variable&gt;'.
  required final pulumi.Input<String> issuer,

  /// Subject parameter name to pass through.
  /// Must be in the format '$context.variables.&lt;name_of_variable&gt;'.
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
