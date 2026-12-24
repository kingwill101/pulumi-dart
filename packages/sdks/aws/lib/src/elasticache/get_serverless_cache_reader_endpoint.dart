// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServerlessCacheReaderEndpoint({
  /// The DNS hostname of the cache node.
  required final pulumi.Input<String> address,

  /// The port number that the cache engine is listening on. Set as integer.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': address, 'port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
