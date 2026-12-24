// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification of the GRPC Endpoint.
class const GoogleCloudNetworksecurityV1beta1GrpcEndpointResponse({
  /// The target URI of the gRPC endpoint. Only UDS path is supported, and should start with "unix:".
  required final pulumi.Input<String> targetUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetUri': targetUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetUri: pulumi.decodeInput(map['targetUri'], pulumi.decodeString),
    );
  }
}
