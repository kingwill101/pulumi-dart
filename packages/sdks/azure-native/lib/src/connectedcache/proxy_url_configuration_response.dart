// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ProxyUrl configuration of cache node
class const ProxyUrlConfigurationResponse({
  /// Host Proxy Address configuration along with port number. This can be a proxy or ip address. ex: xx.xx.xx.xxxx:80 or host name http://exampleproxy.com:80
  final pulumi.Input<String?>? proxyUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'proxyUrl': ?proxyUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      proxyUrl: pulumi.decodeOptionalInput(
        map['proxyUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
