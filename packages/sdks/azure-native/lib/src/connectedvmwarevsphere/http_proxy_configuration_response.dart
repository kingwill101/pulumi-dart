// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// HTTP Proxy configuration for the VM.
class const HttpProxyConfigurationResponse({
  /// Gets or sets httpsProxy url.
  final pulumi.Input<String?>? httpsProxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'httpsProxy': ?httpsProxy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpsProxy: pulumi.decodeOptionalInput(
        map['httpsProxy'],
        pulumi.decodeString,
      ),
    );
  }
}
