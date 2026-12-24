// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_gcp_config_access_config.dart';

class const ClusterGcpConfig({
  /// The configuration of access to the Kafka cluster.
  /// Structure is documented below.
  required final pulumi.Input<ClusterGcpConfigAccessConfig> accessConfig,

  /// The Cloud KMS Key name to use for encryption. The key must be located in the same region as the cluster and cannot be changed. Must be in the format `projects/PROJECT_ID/locations/LOCATION/keyRings/KEY_RING/cryptoKeys/KEY`.
  final pulumi.Input<String?>? kmsKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessConfig':
          pulumi.Input.mapInputValue<
            ClusterGcpConfigAccessConfig,
            Map<String, dynamic>
          >(accessConfig, (value) => value.toMap()),
      'kmsKey': ?kmsKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessConfig: pulumi.decodeObjectInput(
        map['accessConfig'],
        ClusterGcpConfigAccessConfig.fromMap,
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
    );
  }
}
