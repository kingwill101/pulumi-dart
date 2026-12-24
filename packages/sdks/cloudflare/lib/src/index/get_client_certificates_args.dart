// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_client_certificates_get_client_certificates_args_doc}
/// Arguments for getClientCertificates.
/// {@endtemplate}
/// {@macro pulumi_index_get_client_certificates_get_client_certificates_args_doc}
class const GetClientCertificatesArgs({
  /// Limit to the number of records returned.
  final pulumi.Input<int?>? limit,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Offset the results.
  final pulumi.Input<int?>? offset,

  /// Client Certitifcate Status to filter results by.
  /// Available values: "all", "active", "pending*reactivation", "pending*revocation", "revoked".
  final pulumi.Input<String?>? status,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limit': ?limit,
      'maxItems': ?maxItems,
      'offset': ?offset,
      'status': ?status,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeInt),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      offset: pulumi.decodeOptionalInput(map['offset'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
