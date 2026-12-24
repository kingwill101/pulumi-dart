// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aaaa_record_response.dart';
import 'arecord_response.dart';
import 'caa_record_response.dart';
import 'cname_record_response.dart';
import 'ds_record_response.dart';
import 'mx_record_response.dart';
import 'naptr_record_response.dart';
import 'ns_record_response.dart';
import 'ptr_record_response.dart';
import 'soa_record_response.dart';
import 'srv_record_response.dart';
import 'sub_resource_response.dart';
import 'system_data_response.dart';
import 'tlsa_record_response.dart';
import 'txt_record_response.dart';

/// Result data returned by getRecordSet.
class const GetRecordSetResult({
  /// The list of A records in the record set.
  final List<ARecordResponse>? aRecords,

  /// The list of AAAA records in the record set.
  final List<AaaaRecordResponse>? aaaaRecords,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The list of CAA records in the record set.
  final List<CaaRecordResponse>? caaRecords,

  /// The CNAME record in the  record set.
  final CnameRecordResponse? cnameRecord,

  /// The list of DS records in the record set.
  final List<DsRecordResponse>? dsRecords,

  /// The etag of the record set.
  final String? etag,

  /// Fully qualified domain name of the record set.
  final String? fqdn,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The metadata attached to the record set.
  final Map<String, String>? metadata,

  /// The list of MX records in the record set.
  final List<MxRecordResponse>? mxRecords,

  /// The name of the resource
  final String? name,

  /// The list of NAPTR records in the record set.
  final List<NaptrRecordResponse>? naptrRecords,

  /// The list of NS records in the record set.
  final List<NsRecordResponse>? nsRecords,

  /// provisioning State of the record set.
  final String? provisioningState,

  /// The list of PTR records in the record set.
  final List<PtrRecordResponse>? ptrRecords,

  /// The SOA record in the record set.
  final SoaRecordResponse? soaRecord,

  /// The list of SRV records in the record set.
  final List<SrvRecordResponse>? srvRecords,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// A reference to an azure resource from where the dns resource value is taken.
  final SubResourceResponse? targetResource,

  /// The list of TLSA records in the record set.
  final List<TlsaRecordResponse>? tlsaRecords,

  /// A reference to an azure traffic manager profile resource from where the dns resource value is taken.
  final SubResourceResponse? trafficManagementProfile,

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
      'caaRecords': ?switch (caaRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<CaaRecordResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'cnameRecord': ?cnameRecord?.toMap(),
      'dsRecords': ?switch (dsRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<DsRecordResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'etag': ?etag,
      'fqdn': ?fqdn,
      'id': ?id,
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
      'naptrRecords': ?switch (naptrRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<NaptrRecordResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'nsRecords': ?switch (nsRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<NsRecordResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'provisioningState': ?provisioningState,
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
      'targetResource': ?targetResource?.toMap(),
      'tlsaRecords': ?switch (tlsaRecords) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TlsaRecordResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'trafficManagementProfile': ?trafficManagementProfile?.toMap(),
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
      caaRecords: pulumi.decodeOptional(
        map['caaRecords'],
        (value) => pulumi.decodeObjectList(value, CaaRecordResponse.fromMap),
      ),
      cnameRecord: pulumi.decodeNullableObject(
        map['cnameRecord'],
        CnameRecordResponse.fromMap,
      ),
      dsRecords: pulumi.decodeOptional(
        map['dsRecords'],
        (value) => pulumi.decodeObjectList(value, DsRecordResponse.fromMap),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mxRecords: pulumi.decodeOptional(
        map['mxRecords'],
        (value) => pulumi.decodeObjectList(value, MxRecordResponse.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      naptrRecords: pulumi.decodeOptional(
        map['naptrRecords'],
        (value) => pulumi.decodeObjectList(value, NaptrRecordResponse.fromMap),
      ),
      nsRecords: pulumi.decodeOptional(
        map['nsRecords'],
        (value) => pulumi.decodeObjectList(value, NsRecordResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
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
      targetResource: pulumi.decodeNullableObject(
        map['targetResource'],
        SubResourceResponse.fromMap,
      ),
      tlsaRecords: pulumi.decodeOptional(
        map['tlsaRecords'],
        (value) => pulumi.decodeObjectList(value, TlsaRecordResponse.fromMap),
      ),
      trafficManagementProfile: pulumi.decodeNullableObject(
        map['trafficManagementProfile'],
        SubResourceResponse.fromMap,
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
