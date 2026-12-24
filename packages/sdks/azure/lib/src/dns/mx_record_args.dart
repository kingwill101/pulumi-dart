// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mx_record_record.dart';

/// {@template pulumi_dns_mx_record_mx_record_args_doc}
/// The set of arguments for MxRecord.
/// {@endtemplate}
/// {@macro pulumi_dns_mx_record_mx_record_args_doc}
class const MxRecordArgs({
  /// The name of the DNS MX Record. Defaults to `@` (root). Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A list of values that make up the MX record. Each `record` block supports fields documented below.
  required final pulumi.Input<List<MxRecordRecord>> records,

  /// Specifies the resource group where the DNS Zone (parent resource) exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Time To Live (TTL) of the DNS record in seconds.
  required final pulumi.Input<int> ttl,

  /// Specifies the DNS Zone where the resource exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'records':
          pulumi.Input.mapInputValue<
            List<MxRecordRecord>,
            List<Map<String, dynamic>>
          >(
            records,
            (value) =>
                pulumi.Input.encodeList<MxRecordRecord, Map<String, dynamic>>(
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
        (value) => pulumi.decodeObjectList(value, MxRecordRecord.fromMap),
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
