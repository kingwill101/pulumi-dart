// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKubernetesClusterBootstrapProfile({
  /// The source from which artifacts are pulled during bootstrap.
  required final pulumi.Input<String> artifactSource,

  /// The ID of the Azure Container Registry used for caching artifacts during bootstrap.
  required final pulumi.Input<String> containerRegistryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactSource': artifactSource,
      'containerRegistryId': containerRegistryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactSource: pulumi.decodeInput(
        map['artifactSource'],
        pulumi.decodeString,
      ),
      containerRegistryId: pulumi.decodeInput(
        map['containerRegistryId'],
        pulumi.decodeString,
      ),
    );
  }
}
