// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZonesZonePrimaryNameserver({
  /// Public IPv4 or IPv6 address of the primary nameserver.
  required final pulumi.Input<String> address,

  /// Port of the primary nameserver.
  required final pulumi.Input<int> port,

  /// Transaction signature (TSIG) algorithm used to generate the TSIG key.
  required final pulumi.Input<String> tsigAlgorithm,

  /// Transaction signature (TSIG) key
  required final pulumi.Input<String> tsigKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'port': port,
      'tsigAlgorithm': tsigAlgorithm,
      'tsigKey': tsigKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      tsigAlgorithm: pulumi.decodeInput(
        map['tsigAlgorithm'],
        pulumi.decodeString,
      ),
      tsigKey: pulumi.decodeInput(map['tsigKey'], pulumi.decodeString),
    );
  }
}
