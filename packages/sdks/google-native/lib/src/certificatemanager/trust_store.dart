// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'intermediate_ca.dart';
import 'trust_anchor.dart';

/// Defines a trust store.
class const TrustStore({
  /// Set of intermediate CA certificates used for the path building phase of chain validation. The field is currently not supported if TrustConfig is used for the workload certificate feature.
  final pulumi.Input<List<IntermediateCA>?>? intermediateCas,

  /// List of Trust Anchors to be used while performing validation against a given TrustStore.
  final pulumi.Input<List<TrustAnchor>?>? trustAnchors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'intermediateCas':
          ?pulumi.Input.mapOptionalInputValue<
            List<IntermediateCA>,
            List<Map<String, dynamic>>
          >(
            intermediateCas,
            (value) =>
                pulumi.Input.encodeList<IntermediateCA, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'trustAnchors':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrustAnchor>,
            List<Map<String, dynamic>>
          >(
            trustAnchors,
            (value) =>
                pulumi.Input.encodeList<TrustAnchor, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      intermediateCas: pulumi.decodeOptionalInput(
        map['intermediateCas'],
        (value) => pulumi.decodeObjectList(value, IntermediateCA.fromMap),
      ),
      trustAnchors: pulumi.decodeOptionalInput(
        map['trustAnchors'],
        (value) => pulumi.decodeObjectList(value, TrustAnchor.fromMap),
      ),
    );
  }
}
