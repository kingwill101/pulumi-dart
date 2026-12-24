// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Web proxy configuration.
class const WebProxyConfigurationResponse({
  /// Bypass list for the web proxy.
  final pulumi.Input<List<String>?>? bypassList,

  /// Connection URI of the web proxy.
  final pulumi.Input<String?>? connectionUri,

  /// Port of the web proxy.
  final pulumi.Input<String?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypassList': ?bypassList,
      'connectionUri': ?connectionUri,
      'port': ?port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypassList: pulumi.decodeOptionalInput(
        map['bypassList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectionUri: pulumi.decodeOptionalInput(
        map['connectionUri'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeString),
    );
  }
}
