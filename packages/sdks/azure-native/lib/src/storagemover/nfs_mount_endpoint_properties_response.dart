// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of NFS share endpoint.
class const NfsMountEndpointPropertiesResponse({
  /// A description for the Endpoint.
  final pulumi.Input<String?>? description,

  /// The Endpoint resource type.
  /// Expected value is 'NfsMount'.
  required final pulumi.Input<String> endpointType,

  /// The directory being exported from the server.
  required final pulumi.Input<String> export,

  /// The host name or IP address of the server exporting the file system.
  required final pulumi.Input<String> host,

  /// The NFS protocol version.
  final pulumi.Input<String?>? nfsVersion,

  /// The provisioning state of this resource.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'endpointType': endpointType,
      'export': export,
      'host': host,
      'nfsVersion': ?nfsVersion,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      export: pulumi.decodeInput(map['export'], pulumi.decodeString),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      nfsVersion: pulumi.decodeOptionalInput(
        map['nfsVersion'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
