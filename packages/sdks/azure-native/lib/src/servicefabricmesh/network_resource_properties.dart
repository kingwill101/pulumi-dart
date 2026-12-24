// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes properties of a network resource.
class const NetworkResourceProperties({
  /// User readable description of the network.
  final pulumi.Input<String?>? description,

  /// The type of a Service Fabric container network.
  /// Expected value is 'NetworkResourceProperties'.
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': ?description, 'kind': kind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}
