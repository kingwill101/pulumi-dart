// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IngressProfile represents an ingress profile.
class const IngressProfile({
  /// The ingress profile name.
  final pulumi.Input<String?>? name,

  /// Ingress visibility.
  final pulumi.Input<dynamic>? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'visibility': ?visibility};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      visibility: pulumi.decodeOptionalInput(
        map['visibility'],
        (value) => value,
      ),
    );
  }
}
