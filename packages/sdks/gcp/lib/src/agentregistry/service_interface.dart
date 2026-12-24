// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceInterface({
  /// The protocol binding of the interface.
  /// Possible values are: `JSONRPC`, `GRPC`, `HTTP_JSON`.
  required final pulumi.Input<String> protocolBinding,

  /// The destination URL.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'protocolBinding': protocolBinding, 'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protocolBinding: pulumi.decodeInput(
        map['protocolBinding'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
