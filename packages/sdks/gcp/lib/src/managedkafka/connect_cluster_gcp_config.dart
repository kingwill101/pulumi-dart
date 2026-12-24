// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_cluster_gcp_config_access_config.dart';

class const ConnectClusterGcpConfig({
  /// The configuration of access to the Kafka Connect cluster.
  /// Structure is documented below.
  required final pulumi.Input<ConnectClusterGcpConfigAccessConfig> accessConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessConfig':
          pulumi.Input.mapInputValue<
            ConnectClusterGcpConfigAccessConfig,
            Map<String, dynamic>
          >(accessConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessConfig: pulumi.decodeObjectInput(
        map['accessConfig'],
        ConnectClusterGcpConfigAccessConfig.fromMap,
      ),
    );
  }
}
