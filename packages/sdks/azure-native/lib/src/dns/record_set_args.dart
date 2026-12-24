// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aaaa_record.dart';
import 'arecord.dart';
import 'caa_record.dart';
import 'cname_record.dart';
import 'ds_record.dart';
import 'mx_record.dart';
import 'naptr_record.dart';
import 'ns_record.dart';
import 'ptr_record.dart';
import 'soa_record.dart';
import 'srv_record.dart';
import 'sub_resource.dart';
import 'tlsa_record.dart';
import 'txt_record.dart';

/// {@template pulumi_dns_record_set_args_doc}
/// The set of arguments for RecordSet.
/// {@endtemplate}
/// {@macro pulumi_dns_record_set_args_doc}
class const RecordSetArgs({
  /// The list of A records in the record set.
  final pulumi.Input<List<ARecord>?>? aRecords,

  /// The list of AAAA records in the record set.
  final pulumi.Input<List<AaaaRecord>?>? aaaaRecords,

  /// The list of CAA records in the record set.
  final pulumi.Input<List<CaaRecord>?>? caaRecords,

  /// The CNAME record in the  record set.
  final pulumi.Input<CnameRecord?>? cnameRecord,

  /// The list of DS records in the record set.
  final pulumi.Input<List<DsRecord>?>? dsRecords,

  /// The metadata attached to the record set.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The list of MX records in the record set.
  final pulumi.Input<List<MxRecord>?>? mxRecords,

  /// The list of NAPTR records in the record set.
  final pulumi.Input<List<NaptrRecord>?>? naptrRecords,

  /// The list of NS records in the record set.
  final pulumi.Input<List<NsRecord>?>? nsRecords,

  /// The list of PTR records in the record set.
  final pulumi.Input<List<PtrRecord>?>? ptrRecords,

  /// The type of DNS record in this record set.
  required final pulumi.Input<String> recordType,

  /// The name of the record set, relative to the name of the zone.
  final pulumi.Input<String?>? relativeRecordSetName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The SOA record in the record set.
  final pulumi.Input<SoaRecord?>? soaRecord,

  /// The list of SRV records in the record set.
  final pulumi.Input<List<SrvRecord>?>? srvRecords,

  /// A reference to an azure resource from where the dns resource value is taken.
  final pulumi.Input<SubResource?>? targetResource,

  /// The list of TLSA records in the record set.
  final pulumi.Input<List<TlsaRecord>?>? tlsaRecords,

  /// A reference to an azure traffic manager profile resource from where the dns resource value is taken.
  final pulumi.Input<SubResource?>? trafficManagementProfile,

  /// The TTL (time-to-live) of the records in the record set.
  final pulumi.Input<double?>? ttl,

  /// The list of TXT records in the record set.
  final pulumi.Input<List<TxtRecord>?>? txtRecords,

  /// The name of the DNS zone (without a terminating dot).
  required final pulumi.Input<String> zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<ARecord>,
            List<Map<String, dynamic>>
          >(
            aRecords,
            (value) => pulumi.Input.encodeList<ARecord, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'aaaaRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<AaaaRecord>,
            List<Map<String, dynamic>>
          >(
            aaaaRecords,
            (value) =>
                pulumi.Input.encodeList<AaaaRecord, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'caaRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<CaaRecord>,
            List<Map<String, dynamic>>
          >(
            caaRecords,
            (value) => pulumi.Input.encodeList<CaaRecord, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'cnameRecord':
          ?pulumi.Input.mapOptionalInputValue<
            CnameRecord,
            Map<String, dynamic>
          >(cnameRecord, (value) => value.toMap()),
      'dsRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<DsRecord>,
            List<Map<String, dynamic>>
          >(
            dsRecords,
            (value) => pulumi.Input.encodeList<DsRecord, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'metadata': ?metadata,
      'mxRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<MxRecord>,
            List<Map<String, dynamic>>
          >(
            mxRecords,
            (value) => pulumi.Input.encodeList<MxRecord, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'naptrRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<NaptrRecord>,
            List<Map<String, dynamic>>
          >(
            naptrRecords,
            (value) =>
                pulumi.Input.encodeList<NaptrRecord, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'nsRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<NsRecord>,
            List<Map<String, dynamic>>
          >(
            nsRecords,
            (value) => pulumi.Input.encodeList<NsRecord, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'ptrRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<PtrRecord>,
            List<Map<String, dynamic>>
          >(
            ptrRecords,
            (value) => pulumi.Input.encodeList<PtrRecord, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'recordType': recordType,
      'relativeRecordSetName': ?relativeRecordSetName,
      'resourceGroupName': resourceGroupName,
      'soaRecord':
          ?pulumi.Input.mapOptionalInputValue<SoaRecord, Map<String, dynamic>>(
            soaRecord,
            (value) => value.toMap(),
          ),
      'srvRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<SrvRecord>,
            List<Map<String, dynamic>>
          >(
            srvRecords,
            (value) => pulumi.Input.encodeList<SrvRecord, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'targetResource':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(targetResource, (value) => value.toMap()),
      'tlsaRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<TlsaRecord>,
            List<Map<String, dynamic>>
          >(
            tlsaRecords,
            (value) =>
                pulumi.Input.encodeList<TlsaRecord, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'trafficManagementProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(trafficManagementProfile, (value) => value.toMap()),
      'ttl': ?ttl,
      'txtRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<TxtRecord>,
            List<Map<String, dynamic>>
          >(
            txtRecords,
            (value) => pulumi.Input.encodeList<TxtRecord, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'zoneName': zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aRecords: pulumi.decodeOptionalInput(
        map['aRecords'],
        (value) => pulumi.decodeObjectList(value, ARecord.fromMap),
      ),
      aaaaRecords: pulumi.decodeOptionalInput(
        map['aaaaRecords'],
        (value) => pulumi.decodeObjectList(value, AaaaRecord.fromMap),
      ),
      caaRecords: pulumi.decodeOptionalInput(
        map['caaRecords'],
        (value) => pulumi.decodeObjectList(value, CaaRecord.fromMap),
      ),
      cnameRecord: pulumi.decodeOptionalObjectInput(
        map['cnameRecord'],
        CnameRecord.fromMap,
      ),
      dsRecords: pulumi.decodeOptionalInput(
        map['dsRecords'],
        (value) => pulumi.decodeObjectList(value, DsRecord.fromMap),
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mxRecords: pulumi.decodeOptionalInput(
        map['mxRecords'],
        (value) => pulumi.decodeObjectList(value, MxRecord.fromMap),
      ),
      naptrRecords: pulumi.decodeOptionalInput(
        map['naptrRecords'],
        (value) => pulumi.decodeObjectList(value, NaptrRecord.fromMap),
      ),
      nsRecords: pulumi.decodeOptionalInput(
        map['nsRecords'],
        (value) => pulumi.decodeObjectList(value, NsRecord.fromMap),
      ),
      ptrRecords: pulumi.decodeOptionalInput(
        map['ptrRecords'],
        (value) => pulumi.decodeObjectList(value, PtrRecord.fromMap),
      ),
      recordType: pulumi.decodeInput(map['recordType'], pulumi.decodeString),
      relativeRecordSetName: pulumi.decodeOptionalInput(
        map['relativeRecordSetName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      soaRecord: pulumi.decodeOptionalObjectInput(
        map['soaRecord'],
        SoaRecord.fromMap,
      ),
      srvRecords: pulumi.decodeOptionalInput(
        map['srvRecords'],
        (value) => pulumi.decodeObjectList(value, SrvRecord.fromMap),
      ),
      targetResource: pulumi.decodeOptionalObjectInput(
        map['targetResource'],
        SubResource.fromMap,
      ),
      tlsaRecords: pulumi.decodeOptionalInput(
        map['tlsaRecords'],
        (value) => pulumi.decodeObjectList(value, TlsaRecord.fromMap),
      ),
      trafficManagementProfile: pulumi.decodeOptionalObjectInput(
        map['trafficManagementProfile'],
        SubResource.fromMap,
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeNumber),
      txtRecords: pulumi.decodeOptionalInput(
        map['txtRecords'],
        (value) => pulumi.decodeObjectList(value, TxtRecord.fromMap),
      ),
      zoneName: pulumi.decodeInput(map['zoneName'], pulumi.decodeString),
    );
  }
}
