// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_rego_metadata_filter.dart';

/// {@template pulumi_index_get_zero_trust_cws_rego_metadata_get_zero_trust_cws_rego_metadata_args_doc}
/// Arguments for getZeroTrustCwsRegoMetadata.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_rego_metadata_get_zero_trust_cws_rego_metadata_args_doc}
class const GetZeroTrustCwsRegoMetadataArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetZeroTrustCwsRegoMetadataFilter?>? filter,

  /// ID of the rego metadata document to retrieve
  final pulumi.Input<String?>? regoMetadataId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustCwsRegoMetadataFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'regoMetadataId': ?regoMetadataId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustCwsRegoMetadataFilter.fromMap,
      ),
      regoMetadataId: pulumi.decodeOptionalInput(
        map['regoMetadataId'],
        pulumi.decodeString,
      ),
    );
  }
}
