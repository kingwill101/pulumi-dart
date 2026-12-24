// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderProxy({
  /// When `true` the provider will discover the proxy configuration from environment variables. This is based upon [`http.ProxyFromEnvironment`](https://pkg.go.dev/net/http#ProxyFromEnvironment) and it supports the same environment variables (default: `true`).
  final pulumi.Input<bool?>? fromEnv,

  /// Password used for Basic authentication against the Proxy.
  final pulumi.Input<String?>? password,

  /// URL used to connect to the Proxy. Accepted schemes are: `http`, `https`, `socks5`.
  final pulumi.Input<String?>? url,

  /// Username (or Token) used for Basic authentication against the Proxy.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fromEnv': ?fromEnv,
      'password': ?password,
      'url': ?url,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fromEnv: pulumi.decodeOptionalInput(map['fromEnv'], pulumi.decodeBool),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
