// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Database mirroring endpoint related properties.
class const DBMEndpointResponse({
  /// Name of the certificate.
  required final pulumi.Input<String> certificateName,

  /// The type of connection authentication required for connections to this endpoint
  required final pulumi.Input<String> connectionAuth,

  /// Encryption Algorithm
  required final pulumi.Input<String> encryptionAlgorithm,

  /// Name of the database mirroring endpoint.
  required final pulumi.Input<String> endpointName,

  /// Listener IP address.
  required final pulumi.Input<String> ipAddress,

  /// Is the port number dynamically assigned.
  required final pulumi.Input<bool> isDynamicPort,

  /// Is Encryption enabled
  required final pulumi.Input<bool> isEncryptionEnabled,

  /// The port number that the endpoint is listening on.
  required final pulumi.Input<int> port,

  /// Mirroring Role
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': certificateName,
      'connectionAuth': connectionAuth,
      'encryptionAlgorithm': encryptionAlgorithm,
      'endpointName': endpointName,
      'ipAddress': ipAddress,
      'isDynamicPort': isDynamicPort,
      'isEncryptionEnabled': isEncryptionEnabled,
      'port': port,
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      connectionAuth: pulumi.decodeInput(
        map['connectionAuth'],
        pulumi.decodeString,
      ),
      encryptionAlgorithm: pulumi.decodeInput(
        map['encryptionAlgorithm'],
        pulumi.decodeString,
      ),
      endpointName: pulumi.decodeInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      isDynamicPort: pulumi.decodeInput(
        map['isDynamicPort'],
        pulumi.decodeBool,
      ),
      isEncryptionEnabled: pulumi.decodeInput(
        map['isEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
