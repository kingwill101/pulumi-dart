// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ContainerExtendedResourceRequest has the mapping of container name, extended resource name to the device request name.
class const ContainerExtendedResourceRequest({
  /// The name of the container requesting resources.
  required final pulumi.Input<String> containerName,

  /// The name of the request in the special ResourceClaim which corresponds to the extended resource.
  required final pulumi.Input<String> requestName,

  /// The name of the extended resource in that container which gets backed by DRA.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': containerName,
      'requestName': requestName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      requestName: pulumi.decodeInput(map['requestName'], pulumi.decodeString),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
