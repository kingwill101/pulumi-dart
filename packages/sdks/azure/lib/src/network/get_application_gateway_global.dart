// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayGlobal({
  /// Whether Application Gateway's Request buffer is enabled.
  required final pulumi.Input<bool> requestBufferingEnabled,

  /// Whether Application Gateway's Response buffer is enabled.
  required final pulumi.Input<bool> responseBufferingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestBufferingEnabled': requestBufferingEnabled,
      'responseBufferingEnabled': responseBufferingEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestBufferingEnabled: pulumi.decodeInput(
        map['requestBufferingEnabled'],
        pulumi.decodeBool,
      ),
      responseBufferingEnabled: pulumi.decodeInput(
        map['responseBufferingEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
