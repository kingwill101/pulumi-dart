// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupImageRegistryCredential({
  /// The password with which to connect to the registry. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? password,

  /// The address to use to connect to the registry without protocol ("https"/"http"). For example: "myacr.acr.io". Changing this forces a new resource to be created.
  required final pulumi.Input<String> server,

  /// The identity ID for the private registry. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? userAssignedIdentityId,

  /// The username with which to connect to the registry. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': ?password,
      'server': server,
      'userAssignedIdentityId': ?userAssignedIdentityId,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
      userAssignedIdentityId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
