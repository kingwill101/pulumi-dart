// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of a NotificationHub BaiduCredential.
class const BaiduCredentialResponse({
  /// Gets or sets baidu Api Key.
  required final pulumi.Input<String> baiduApiKey,

  /// Gets or sets baidu Endpoint.
  required final pulumi.Input<String> baiduEndPoint,

  /// Gets or sets baidu Secret Key
  required final pulumi.Input<String> baiduSecretKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baiduApiKey': baiduApiKey,
      'baiduEndPoint': baiduEndPoint,
      'baiduSecretKey': baiduSecretKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baiduApiKey: pulumi.decodeInput(map['baiduApiKey'], pulumi.decodeString),
      baiduEndPoint: pulumi.decodeInput(
        map['baiduEndPoint'],
        pulumi.decodeString,
      ),
      baiduSecretKey: pulumi.decodeInput(
        map['baiduSecretKey'],
        pulumi.decodeString,
      ),
    );
  }
}
