// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aaaa_record_response.dart';
import 'arecord_response.dart';
import 'cname_record_response.dart';
import 'mx_record_response.dart';
import 'ptr_record_response.dart';
import 'soa_record_response.dart';
import 'srv_record_response.dart';
import 'system_data_response.dart';
import 'txt_record_response.dart';

/// Result data returned by getPrivateRecordSet.
class const GetPrivateRecordSetResult({
  /// The list of A records in the record set.
  final List<ARecordResponse>? aRecords,

  /// The list of AAAA records in the record set.
  final List<AaaaRecordResponse>? aaaaRecords,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The CNAME record in the record set.
  final CnameRecordResponse? cnameRecord,

  /// The ETag of the record set.
  final String? etag,

  /// Fully qualified domain name of the record set.
  final String? fqdn,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Is the record set auto-registered in the Private DNS zone through a virtual network link?
  final bool? isAutoRegistered,

  /// The metadata attached to the record set.
  final Map<String, String>? metadata,

  /// The list of MX records in the record set.
  final List<MxRecordResponse>? mxRecords,

  /// The name of the resource
  final String? name,

  /// The list of PTR records in the record set.
  final List<PtrRecordResponse>? ptrRecords,

  /// The SOA record in the record set.
  final SoaRecordResponse? soaRecord,

  /// The list of SRV records in the record set.
  final List<SrvRecordResponse>? srvRecords,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The TTL (time-to-live) of the records in the record set.
  final double? ttl,

  /// The list of TXT records in the record set.
  final List<TxtRecordResponse>? txtRecords,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aRecords': ?switch (aRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ARecordResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'aaaaRecords': ?switch (aaaaRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<AaaaRecordResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'azureApiVersion': ?azureApiVersion,
      'cnameRecord': ?cnameRecord?.toMap(),
      'etag': ?etag,
      'fqdn': ?fqdn,
      'id': ?id,
      'isAutoRegistered': ?isAutoRegistered,
      'metadata': ?metadata,
      'mxRecords': ?switch (mxRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<MxRecordResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'ptrRecords': ?switch (ptrRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<PtrRecordResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'soaRecord': ?soaRecord?.toMap(),
      'srvRecords': ?switch (srvRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SrvRecordResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'systemData': ?systemData?.toMap(),
      'ttl': ?ttl,
      'txtRecords': ?switch (txtRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TxtRecordResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aRecords: pulumi.decodeOptional(
        map['aRecords'],
        (value) => pulumi.decodeObjectList(value, ARecordResponse.fromMap),
      ),
      aaaaRecords: pulumi.decodeOptional(
        map['aaaaRecords'],
        (value) => pulumi.decodeObjectList(value, AaaaRecordResponse.fromMap),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cnameRecord: pulumi.decodeNullableObject(
        map['cnameRecord'],
        CnameRecordResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isAutoRegistered: pulumi.decodeOptional(
        map['isAutoRegistered'],
        pulumi.decodeBool,
      ),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mxRecords: pulumi.decodeOptional(
        map['mxRecords'],
        (value) => pulumi.decodeObjectList(value, MxRecordResponse.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ptrRecords: pulumi.decodeOptional(
        map['ptrRecords'],
        (value) => pulumi.decodeObjectList(value, PtrRecordResponse.fromMap),
      ),
      soaRecord: pulumi.decodeNullableObject(
        map['soaRecord'],
        SoaRecordResponse.fromMap,
      ),
      srvRecords: pulumi.decodeOptional(
        map['srvRecords'],
        (value) => pulumi.decodeObjectList(value, SrvRecordResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeNumber),
      txtRecords: pulumi.decodeOptional(
        map['txtRecords'],
        (value) => pulumi.decodeObjectList(value, TxtRecordResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
