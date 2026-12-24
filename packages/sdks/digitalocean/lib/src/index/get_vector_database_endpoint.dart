// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVectorDatabaseEndpoint({
  /// The gRPC endpoint used to connect to the vector database.
  required final pulumi.Input<String> grpc,

  /// The HTTP endpoint used to connect to the vector database.
  required final pulumi.Input<String> http,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'grpc': grpc, 'http': http};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grpc: pulumi.decodeInput(map['grpc'], pulumi.decodeString),
      http: pulumi.decodeInput(map['http'], pulumi.decodeString),
    );
  }
}
