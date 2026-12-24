// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserSettingsCookieSynchronizationConfigurationAllowlist({
  /// Domain of the cookie.
  required final pulumi.Input<String> domain,

  /// Name of the cookie.
  final pulumi.Input<String?>? name,

  /// Path of the cookie.
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domain': domain, 'name': ?name, 'path': ?path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
