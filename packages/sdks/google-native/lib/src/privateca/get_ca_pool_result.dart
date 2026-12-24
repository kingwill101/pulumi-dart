// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'issuance_policy_response.dart';
import 'publishing_options_response.dart';

/// Result data returned by getCaPool.
class const GetCaPoolResult({
  /// Optional. The IssuancePolicy to control how Certificates will be issued from this CaPool.
  final IssuancePolicyResponse? issuancePolicy,

  /// Optional. Labels with user-defined metadata.
  final Map<String, String>? labels,

  /// The resource name for this CaPool in the format `projects/*/locations/*/caPools/*`.
  final String? name,

  /// Optional. The PublishingOptions to follow when issuing Certificates from any CertificateAuthority in this CaPool.
  final PublishingOptionsResponse? publishingOptions,

  /// Immutable. The Tier of this CaPool.
  final String? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issuancePolicy': ?issuancePolicy?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'publishingOptions': ?publishingOptions?.toMap(),
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuancePolicy: pulumi.decodeNullableObject(
        map['issuancePolicy'],
        IssuancePolicyResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publishingOptions: pulumi.decodeNullableObject(
        map['publishingOptions'],
        PublishingOptionsResponse.fromMap,
      ),
      tier: pulumi.decodeOptional(map['tier'], pulumi.decodeString),
    );
  }
}
