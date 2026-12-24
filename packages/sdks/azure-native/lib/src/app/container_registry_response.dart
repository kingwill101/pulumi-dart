// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model representing a mapping from a container registry to the identity used to connect to it.
class const ContainerRegistryResponse({
  /// Login server of the container registry.
  required final pulumi.Input<String> containerRegistryServer,

  /// Resource ID of the managed identity.
  required final pulumi.Input<String> identityResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRegistryServer': containerRegistryServer,
      'identityResourceId': identityResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRegistryServer: pulumi.decodeInput(
        map['containerRegistryServer'],
        pulumi.decodeString,
      ),
      identityResourceId: pulumi.decodeInput(
        map['identityResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
