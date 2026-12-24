// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trust_store_ca_certificates_bundle_source.dart';
import 'trust_store_timeouts.dart';

/// Input properties used for looking up and filtering TrustStore resources.
class const TrustStoreState({
  /// ARN of the trust store.
  final pulumi.Input<String?>? arn,

  /// Configuration block for the CA certificates bundle source. See `caCertificatesBundleSource` below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<TrustStoreCaCertificatesBundleSource?>?
  caCertificatesBundleSource,

  /// ETag of the trust store.
  final pulumi.Input<String?>? etag,

  /// Name of the trust store. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Number of CA certificates in the trust store.
  final pulumi.Input<int?>? numberOfCaCertificates,

  /// Key-value tags for the place index. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<TrustStoreTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'caCertificatesBundleSource':
          ?pulumi.Input.mapOptionalInputValue<
            TrustStoreCaCertificatesBundleSource,
            Map<String, dynamic>
          >(caCertificatesBundleSource, (value) => value.toMap()),
      'etag': ?etag,
      'name': ?name,
      'numberOfCaCertificates': ?numberOfCaCertificates,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            TrustStoreTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      caCertificatesBundleSource: pulumi.decodeOptionalObjectInput(
        map['caCertificatesBundleSource'],
        TrustStoreCaCertificatesBundleSource.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      numberOfCaCertificates: pulumi.decodeOptionalInput(
        map['numberOfCaCertificates'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        TrustStoreTimeouts.fromMap,
      ),
    );
  }
}
