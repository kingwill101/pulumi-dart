// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mcc_cache_node_tls_certificate_response.dart';

/// Mcc cache node resource auto update properties.
class const MccCacheNodeTlsCertificatePropertiesResponse({
  /// Mcc cache node resource Id.
  required final pulumi.Input<String> cacheNodeId,

  /// Mcc customer resource Id.
  required final pulumi.Input<String> customerId,

  /// Cache node resource tls certificate history details.
  final pulumi.Input<List<MccCacheNodeTlsCertificateResponse>?>?
  tlsCertificateHistory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheNodeId': cacheNodeId,
      'customerId': customerId,
      'tlsCertificateHistory':
          ?pulumi.Input.mapOptionalInputValue<
            List<MccCacheNodeTlsCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            tlsCertificateHistory,
            (value) =>
                pulumi.Input.encodeList<
                  MccCacheNodeTlsCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheNodeId: pulumi.decodeInput(map['cacheNodeId'], pulumi.decodeString),
      customerId: pulumi.decodeInput(map['customerId'], pulumi.decodeString),
      tlsCertificateHistory: pulumi.decodeOptionalInput(
        map['tlsCertificateHistory'],
        (value) => pulumi.decodeObjectList(
          value,
          MccCacheNodeTlsCertificateResponse.fromMap,
        ),
      ),
    );
  }
}
