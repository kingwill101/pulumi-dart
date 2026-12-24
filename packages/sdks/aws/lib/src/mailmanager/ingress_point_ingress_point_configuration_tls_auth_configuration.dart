// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingress_point_ingress_point_configuration_tls_auth_configuration_trust_store.dart';

class const IngressPointIngressPointConfigurationTlsAuthConfiguration({
  /// Trust store used to validate client certificates. See `trustStore` Block for details.
  final pulumi.Input<
    IngressPointIngressPointConfigurationTlsAuthConfigurationTrustStore?
  >?
  trustStore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'trustStore':
          ?pulumi.Input.mapOptionalInputValue<
            IngressPointIngressPointConfigurationTlsAuthConfigurationTrustStore,
            Map<String, dynamic>
          >(trustStore, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trustStore: pulumi.decodeOptionalObjectInput(
        map['trustStore'],
        IngressPointIngressPointConfigurationTlsAuthConfigurationTrustStore
            .fromMap,
      ),
    );
  }
}
