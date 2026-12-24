// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkDomain({
  /// Sets whether the domain is local only, preventing it from being accessible externally.
  final pulumi.Input<String?>? localOnly,

  /// Specifies the name of the domain within the network configuration.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? register,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localOnly': ?localOnly,
      'name': ?name,
      'register': ?register,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localOnly: pulumi.decodeOptionalInput(
        map['localOnly'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      register: pulumi.decodeOptionalInput(
        map['register'],
        pulumi.decodeString,
      ),
    );
  }
}
