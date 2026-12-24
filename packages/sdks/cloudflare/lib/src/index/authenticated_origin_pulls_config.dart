// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthenticatedOriginPullsConfig({
  /// Certificate identifier tag.
  final pulumi.Input<String?>? certId,

  /// Indicates whether hostname-level authenticated origin pulls is enabled. A null value voids the association.
  final pulumi.Input<bool?>? enabled,

  /// The hostname on the origin for which the client certificate uploaded will be used.
  final pulumi.Input<String?>? hostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certId': ?certId,
      'enabled': ?enabled,
      'hostname': ?hostname,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certId: pulumi.decodeOptionalInput(map['certId'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
    );
  }
}
