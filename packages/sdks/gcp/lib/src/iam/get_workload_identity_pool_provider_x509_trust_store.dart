// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workload_identity_pool_provider_x509_trust_store_intermediate_ca.dart';
import 'get_workload_identity_pool_provider_x509_trust_store_trust_anchor.dart';

class const GetWorkloadIdentityPoolProviderX509TrustStore({
  /// Set of intermediate CA certificates used for building the trust chain to
  /// trust anchor.
  /// IMPORTANT: Intermediate CAs are only supported when configuring x509 federation.
  required final pulumi.Input<
    List<GetWorkloadIdentityPoolProviderX509TrustStoreIntermediateCa>
  >
  intermediateCas,

  /// List of Trust Anchors to be used while performing validation
  /// against a given TrustStore. The incoming end entity's certificate
  /// must be chained up to one of the trust anchors here.
  required final pulumi.Input<
    List<GetWorkloadIdentityPoolProviderX509TrustStoreTrustAnchor>
  >
  trustAnchors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intermediateCas':
          pulumi.Input.mapInputValue<
            List<GetWorkloadIdentityPoolProviderX509TrustStoreIntermediateCa>,
            List<Map<String, dynamic>>
          >(
            intermediateCas,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkloadIdentityPoolProviderX509TrustStoreIntermediateCa,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trustAnchors':
          pulumi.Input.mapInputValue<
            List<GetWorkloadIdentityPoolProviderX509TrustStoreTrustAnchor>,
            List<Map<String, dynamic>>
          >(
            trustAnchors,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkloadIdentityPoolProviderX509TrustStoreTrustAnchor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intermediateCas: pulumi.decodeInput(
        map['intermediateCas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkloadIdentityPoolProviderX509TrustStoreIntermediateCa.fromMap,
        ),
      ),
      trustAnchors: pulumi.decodeInput(
        map['trustAnchors'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkloadIdentityPoolProviderX509TrustStoreTrustAnchor.fromMap,
        ),
      ),
    );
  }
}
