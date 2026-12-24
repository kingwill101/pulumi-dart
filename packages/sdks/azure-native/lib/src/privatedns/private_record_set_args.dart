// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aaaa_record.dart';
import 'arecord.dart';
import 'cname_record.dart';
import 'mx_record.dart';
import 'ptr_record.dart';
import 'soa_record.dart';
import 'srv_record.dart';
import 'txt_record.dart';

/// {@template pulumi_privatedns_private_record_set_args_doc}
/// The set of arguments for PrivateRecordSet.
/// {@endtemplate}
/// {@macro pulumi_privatedns_private_record_set_args_doc}
class const PrivateRecordSetArgs({
  /// The list of A records in the record set.
  final pulumi.Input<List<ARecord>?>? aRecords,

  /// The list of AAAA records in the record set.
  final pulumi.Input<List<AaaaRecord>?>? aaaaRecords,

  /// The CNAME record in the record set.
  final pulumi.Input<CnameRecord?>? cnameRecord,

  /// The metadata attached to the record set.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The list of MX records in the record set.
  final pulumi.Input<List<MxRecord>?>? mxRecords,

  /// The name of the DNS zone (without a terminating dot).
  required final pulumi.Input<String> privateZoneName,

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

  /// The TTL (time-to-live) of the records in the record set.
  final pulumi.Input<double?>? ttl,

  /// The list of TXT records in the record set.
  final pulumi.Input<List<TxtRecord>?>? txtRecords,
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
      'cnameRecord':
          ?pulumi.Input.mapOptionalInputValue<
            CnameRecord,
            Map<String, dynamic>
          >(cnameRecord, (value) => value.toMap()),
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
      'privateZoneName': privateZoneName,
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
      cnameRecord: pulumi.decodeOptionalObjectInput(
        map['cnameRecord'],
        CnameRecord.fromMap,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mxRecords: pulumi.decodeOptionalInput(
        map['mxRecords'],
        (value) => pulumi.decodeObjectList(value, MxRecord.fromMap),
      ),
      privateZoneName: pulumi.decodeInput(
        map['privateZoneName'],
        pulumi.decodeString,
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
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeNumber),
      txtRecords: pulumi.decodeOptionalInput(
        map['txtRecords'],
        (value) => pulumi.decodeObjectList(value, TxtRecord.fromMap),
      ),
    );
  }
}
