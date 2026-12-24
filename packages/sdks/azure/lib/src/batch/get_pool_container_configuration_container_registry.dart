// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPoolContainerConfigurationContainerRegistry({
  /// The password for the user account.
  required final pulumi.Input<String> password,

  /// The container registry URL. The default is "docker.io".
  required final pulumi.Input<String> registryServer,

  /// The reference to the user assigned identity to use to access an Azure Container Registry instead of username and password.
  required final pulumi.Input<String> userAssignedIdentityId,

  /// The user to use for authentication against the CIFS file system.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': password,
      'registryServer': registryServer,
      'userAssignedIdentityId': userAssignedIdentityId,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      registryServer: pulumi.decodeInput(
        map['registryServer'],
        pulumi.decodeString,
      ),
      userAssignedIdentityId: pulumi.decodeInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
