// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Authentication configuration of a cluster.
class const ServerGroupClusterAuthConfigResponse({
  final pulumi.Input<String?>? activeDirectoryAuth,
  final pulumi.Input<String?>? passwordAuth,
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
        pulumi.decodeString,
      ),
      passwordAuth: pulumi.decodeOptionalInput(
        map['passwordAuth'],
        pulumi.decodeString,
      ),
    );
  }
}
