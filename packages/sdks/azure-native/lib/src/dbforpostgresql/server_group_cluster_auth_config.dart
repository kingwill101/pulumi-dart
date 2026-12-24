// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication configuration of a cluster.
class const ServerGroupClusterAuthConfig({
  final pulumi.Input<dynamic>? activeDirectoryAuth,
  final pulumi.Input<dynamic>? passwordAuth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryAuth': ?activeDirectoryAuth,
      'passwordAuth': ?passwordAuth,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryAuth: pulumi.decodeOptionalInput(
        map['activeDirectoryAuth'],
        (value) => value,
      ),
      passwordAuth: pulumi.decodeOptionalInput(
        map['passwordAuth'],
        (value) => value,
      ),
    );
  }
}
