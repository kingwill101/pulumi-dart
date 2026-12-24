// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZonePrimaryNameserver({
  /// Public IPv4 or IPv6 address of the primary nameserver.
  required final pulumi.Input<String> address,

  /// Port of the primary nameserver.
  final pulumi.Input<int?>? port,

  /// Transaction signature (TSIG) algorithm used to generate the TSIG key.
  final pulumi.Input<String?>? tsigAlgorithm,

  /// Transaction signature (TSIG) key
  final pulumi.Input<String?>? tsigKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'port': ?port,
      'tsigAlgorithm': ?tsigAlgorithm,
      'tsigKey': ?tsigKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      tsigAlgorithm: pulumi.decodeOptionalInput(
        map['tsigAlgorithm'],
        pulumi.decodeString,
      ),
      tsigKey: pulumi.decodeOptionalInput(map['tsigKey'], pulumi.decodeString),
    );
  }
}
