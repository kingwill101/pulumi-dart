// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trust_config_trust_store_intermediate_ca.dart';
import 'trust_config_trust_store_trust_anchor.dart';

class const TrustConfigTrustStore({
  /// Set of intermediate CA certificates used for the path building phase of chain validation.
  /// The field is currently not supported if trust config is used for the workload certificate feature.
  /// Structure is documented below.
  final pulumi.Input<List<TrustConfigTrustStoreIntermediateCa>?>?
  intermediateCas,

  /// List of Trust Anchors to be used while performing validation against a given TrustStore.
  /// Structure is documented below.
  final pulumi.Input<List<TrustConfigTrustStoreTrustAnchor>?>? trustAnchors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intermediateCas':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrustConfigTrustStoreIntermediateCa>,
            List<Map<String, dynamic>>
          >(
            intermediateCas,
            (value) =>
                pulumi.Input.encodeList<
                  TrustConfigTrustStoreIntermediateCa,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trustAnchors':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrustConfigTrustStoreTrustAnchor>,
            List<Map<String, dynamic>>
          >(
            trustAnchors,
            (value) =>
                pulumi.Input.encodeList<
                  TrustConfigTrustStoreTrustAnchor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intermediateCas: pulumi.decodeOptionalInput(
        map['intermediateCas'],
        (value) => pulumi.decodeObjectList(
          value,
          TrustConfigTrustStoreIntermediateCa.fromMap,
        ),
      ),
      trustAnchors: pulumi.decodeOptionalInput(
        map['trustAnchors'],
        (value) => pulumi.decodeObjectList(
          value,
          TrustConfigTrustStoreTrustAnchor.fromMap,
        ),
      ),
    );
  }
}
