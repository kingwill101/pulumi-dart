// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_tls_config_trust_config.dart';

class const ClusterTlsConfig({
  /// The rules for mapping mTLS certificate Distinguished Names (DNs) to shortened principal names for Kafka ACLs. This field corresponds exactly to the ssl.principal.mapping.rules broker config and matches the format and syntax defined in the Apache Kafka documentation. Setting or modifying this field will trigger a rolling restart of the Kafka brokers to apply the change. An empty string means that the default Kafka behavior is used. Example: `RULE:^CN=(.?),OU=ServiceUsers.$/$1@example.com/,DEFAULT`
  final pulumi.Input<String?>? sslPrincipalMappingRules,

  /// The configuration of the broker truststore. If specified, clients can use mTLS for authentication.
  /// Structure is documented below.
  final pulumi.Input<ClusterTlsConfigTrustConfig?>? trustConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sslPrincipalMappingRules': ?sslPrincipalMappingRules,
      'trustConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterTlsConfigTrustConfig,
            Map<String, dynamic>
          >(trustConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sslPrincipalMappingRules: pulumi.decodeOptionalInput(
        map['sslPrincipalMappingRules'],
        pulumi.decodeString,
      ),
      trustConfig: pulumi.decodeOptionalObjectInput(
        map['trustConfig'],
        ClusterTlsConfigTrustConfig.fromMap,
      ),
    );
  }
}
