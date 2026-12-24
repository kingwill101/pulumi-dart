// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolContainerConfigurationContainerRegistry({
  /// The password to log into the registry server. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? password,

  /// The container registry URL. Changing this forces a new resource to be created.
  required final pulumi.Input<String> registryServer,

  /// The reference to the user assigned identity to use to access an Azure Container Registry instead of username and password. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? userAssignedIdentityId,

  /// The user name to log into the registry server. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': ?password,
      'registryServer': registryServer,
      'userAssignedIdentityId': ?userAssignedIdentityId,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      registryServer: pulumi.decodeInput(
        map['registryServer'],
        pulumi.decodeString,
      ),
      userAssignedIdentityId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
