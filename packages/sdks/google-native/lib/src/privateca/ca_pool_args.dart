// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ca_pool_tier.dart';
import 'issuance_policy.dart';
import 'publishing_options.dart';

/// {@template pulumi_privateca_v1_ca_pool_args_doc}
/// The set of arguments for CaPool.
/// {@endtemplate}
/// {@macro pulumi_privateca_v1_ca_pool_args_doc}
class const CaPoolArgs({
  /// Required. It must be unique within a location and match the regular expression `[a-zA-Z0-9_-]{1,63}`
  required final pulumi.Input<String> caPoolId,

  /// Optional. The IssuancePolicy to control how Certificates will be issued from this CaPool.
  final pulumi.Input<IssuancePolicy?>? issuancePolicy,

  /// Optional. Labels with user-defined metadata.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Optional. The PublishingOptions to follow when issuing Certificates from any CertificateAuthority in this CaPool.
  final pulumi.Input<PublishingOptions?>? publishingOptions,

  /// Optional. An ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Immutable. The Tier of this CaPool.
  required final pulumi.Input<CaPoolTier> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caPoolId': caPoolId,
      'issuancePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            IssuancePolicy,
            Map<String, dynamic>
          >(issuancePolicy, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'project': ?project,
      'publishingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            PublishingOptions,
            Map<String, dynamic>
          >(publishingOptions, (value) => value.toMap()),
      'requestId': ?requestId,
      'tier': pulumi.Input.mapInputValue<CaPoolTier, String>(
        tier,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caPoolId: pulumi.decodeInput(map['caPoolId'], pulumi.decodeString),
      issuancePolicy: pulumi.decodeOptionalObjectInput(
        map['issuancePolicy'],
        IssuancePolicy.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      publishingOptions: pulumi.decodeOptionalObjectInput(
        map['publishingOptions'],
        PublishingOptions.fromMap,
      ),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      tier: pulumi.decodeEnumInput(map['tier'], CaPoolTier.fromValue),
    );
  }
}
