// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the nonce used in the login flow.
class const NonceResponse({
  /// The time after the request is made when the nonce should expire.
  final pulumi.Input<String?>? nonceExpirationInterval,

  /// &lt;code&gt;false&lt;/code&gt; if the nonce should not be validated while completing the login flow; otherwise, &lt;code&gt;true&lt;/code&gt;.
  final pulumi.Input<bool?>? validateNonce,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nonceExpirationInterval': ?nonceExpirationInterval,
      'validateNonce': ?validateNonce,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nonceExpirationInterval: pulumi.decodeOptionalInput(
        map['nonceExpirationInterval'],
        pulumi.decodeString,
      ),
      validateNonce: pulumi.decodeOptionalInput(
        map['validateNonce'],
        pulumi.decodeBool,
      ),
    );
  }
}
