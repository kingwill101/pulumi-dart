// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterEncryptionInfoEncryptionInTransit({
  /// Encryption setting for data in transit between clients and brokers. Valid values: `TLS`, `TLS_PLAINTEXT`, and `PLAINTEXT`. Default value is `TLS`.
  final pulumi.Input<String?>? clientBroker,

  /// Whether data communication among broker nodes is encrypted. Default value: `true`.
  final pulumi.Input<bool?>? inCluster,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientBroker': ?clientBroker,
      'inCluster': ?inCluster,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientBroker: pulumi.decodeOptionalInput(
        map['clientBroker'],
        pulumi.decodeString,
      ),
      inCluster: pulumi.decodeOptionalInput(
        map['inCluster'],
        pulumi.decodeBool,
      ),
    );
  }
}
