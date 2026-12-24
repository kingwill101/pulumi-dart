// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesCryptoBackend({
  /// Configures the built-in backend type for the crypto device.
  final pulumi.Input<bool?>? builtIn,

  /// Configures the LKCF backend option for the crypto device.
  final pulumi.Input<bool?>? lkcf,

  /// Sets the number of queues available in the backend for the crypto device.
  final pulumi.Input<double?>? queues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builtIn': ?builtIn,
      'lkcf': ?lkcf,
      'queues': ?queues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builtIn: pulumi.decodeOptionalInput(map['builtIn'], pulumi.decodeBool),
      lkcf: pulumi.decodeOptionalInput(map['lkcf'], pulumi.decodeBool),
      queues: pulumi.decodeOptionalInput(map['queues'], pulumi.decodeNumber),
    );
  }
}
