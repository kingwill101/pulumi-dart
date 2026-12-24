// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkMtu({
  /// Defines the specific size of the MTU for network communication.
  required final pulumi.Input<double> size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': size};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(size: pulumi.decodeInput(map['size'], pulumi.decodeNumber));
  }
}
