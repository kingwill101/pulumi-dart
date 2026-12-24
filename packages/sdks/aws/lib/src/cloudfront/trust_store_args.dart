// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trust_store_ca_certificates_bundle_source.dart';
import 'trust_store_timeouts.dart';

/// {@template pulumi_cloudfront_trust_store_trust_store_args_doc}
/// The set of arguments for TrustStore.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_trust_store_trust_store_args_doc}
class const TrustStoreArgs({
  /// Configuration block for the CA certificates bundle source. See `caCertificatesBundleSource` below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<TrustStoreCaCertificatesBundleSource>
  caCertificatesBundleSource,

  /// Name of the trust store. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Key-value tags for the place index. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<TrustStoreTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificatesBundleSource':
          pulumi.Input.mapInputValue<
            TrustStoreCaCertificatesBundleSource,
            Map<String, dynamic>
          >(caCertificatesBundleSource, (value) => value.toMap()),
      'name': ?name,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            TrustStoreTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificatesBundleSource: pulumi.decodeObjectInput(
        map['caCertificatesBundleSource'],
        TrustStoreCaCertificatesBundleSource.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        TrustStoreTimeouts.fromMap,
      ),
    );
  }
}
