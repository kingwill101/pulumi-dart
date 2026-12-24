// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Connected Subnet properties.
class const ConnectedSubnetResponse({
  /// Switch configuration description.
  final pulumi.Input<String?>? annotation,

  /// Prefix of the Connected Subnet.
  required final pulumi.Input<String> prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'annotation': ?annotation, 'prefix': prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
    );
  }
}
