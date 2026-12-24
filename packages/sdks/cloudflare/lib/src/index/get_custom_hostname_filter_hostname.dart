// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCustomHostnameFilterHostname({
  /// Filters hostnames by a substring match on the hostname value. This parameter cannot be used with the 'id', 'hostname', 'hostname.exact', or 'hostname.startsWith' parameters.
  final pulumi.Input<String?>? contain,

  /// Fully qualified domain name to match against. This parameter cannot be used with the 'id', 'hostname', 'hostname.contain', or 'hostname.startsWith' parameters.
  final pulumi.Input<String?>? exact,

  /// Filters hostnames by a prefix match on the hostname value. This parameter cannot be used with the 'id', 'hostname', 'hostname.exact', or 'hostname.contain' parameters.
  final pulumi.Input<String?>? startsWith,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contain': ?contain,
      'exact': ?exact,
      'startsWith': ?startsWith,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contain: pulumi.decodeOptionalInput(map['contain'], pulumi.decodeString),
      exact: pulumi.decodeOptionalInput(map['exact'], pulumi.decodeString),
      startsWith: pulumi.decodeOptionalInput(
        map['startsWith'],
        pulumi.decodeString,
      ),
    );
  }
}
