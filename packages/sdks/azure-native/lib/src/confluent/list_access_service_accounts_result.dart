// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'confluent_list_metadata_response.dart';
import 'service_account_record_response.dart';

/// Result data returned by listAccessServiceAccounts.
class const ListAccessServiceAccountsResult({
  /// Data of the service accounts list
  final List<ServiceAccountRecordResponse>? data,

  /// Type of response
  final String? kind,

  /// Metadata of the list
  final ConfluentListMetadataResponse? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': ?switch (data) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ServiceAccountRecordResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kind': ?kind,
      'metadata': ?metadata?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeOptional(
        map['data'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceAccountRecordResponse.fromMap,
        ),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        ConfluentListMetadataResponse.fromMap,
      ),
    );
  }
}
