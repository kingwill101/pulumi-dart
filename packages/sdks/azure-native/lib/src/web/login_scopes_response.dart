// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the login flow, including the scopes that should be requested.
class const LoginScopesResponse({
  /// A list of the scopes that should be requested while authenticating.
  final pulumi.Input<List<String>?>? scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scopes': ?scopes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
