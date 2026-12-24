// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'srvrecord_record.dart';

/// {@template pulumi_privatedns_s_rvrecord_srvrecord_args_doc}
/// The set of arguments for SRVRecord.
/// {@endtemplate}
/// {@macro pulumi_privatedns_s_rvrecord_srvrecord_args_doc}
class const SRVRecordArgs({
  /// The name of the DNS SRV Record. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `record` blocks as defined below.
  required final pulumi.Input<List<SRVRecordRecord>> records,

  /// Specifies the resource group where the resource exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Time To Live (TTL) of the DNS record in seconds.
  required final pulumi.Input<int> ttl,

  /// Specifies the Private DNS Zone where the resource exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'records':
          pulumi.Input.mapInputValue<
            List<SRVRecordRecord>,
            List<Map<String, dynamic>>
          >(
            records,
            (value) =>
                pulumi.Input.encodeList<SRVRecordRecord, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'ttl': ttl,
      'zoneName': zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      records: pulumi.decodeInput(
        map['records'],
        (value) => pulumi.decodeObjectList(value, SRVRecordRecord.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
      zoneName: pulumi.decodeInput(map['zoneName'], pulumi.decodeString),
    );
  }
}
