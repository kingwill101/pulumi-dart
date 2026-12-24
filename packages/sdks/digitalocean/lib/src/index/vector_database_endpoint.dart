// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VectorDatabaseEndpoint({
  /// The gRPC endpoint used to connect to the vector database.
  final pulumi.Input<String?>? grpc,

  /// The HTTP endpoint used to connect to the vector database.
  final pulumi.Input<String?>? http,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'grpc': ?grpc, 'http': ?http};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grpc: pulumi.decodeOptionalInput(map['grpc'], pulumi.decodeString),
      http: pulumi.decodeOptionalInput(map['http'], pulumi.decodeString),
    );
  }
}
