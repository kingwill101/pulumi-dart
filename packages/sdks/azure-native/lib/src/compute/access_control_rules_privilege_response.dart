// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of an Access Control Rule Privilege.
class const AccessControlRulesPrivilegeResponse({
  /// The name of the privilege.
  required final pulumi.Input<String> name,

  /// The HTTP path corresponding to the privilege.
  required final pulumi.Input<String> path,

  /// The query parameters to match in the path.
  final pulumi.Input<Map<String, String>?>? queryParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'path': path,
      'queryParameters': ?queryParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      queryParameters: pulumi.decodeOptionalInput(
        map['queryParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
