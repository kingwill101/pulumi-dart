// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'srv_record_record.dart';

/// Input properties used for looking up and filtering SrvRecord resources.
class const SrvRecordState({
  /// The FQDN of the DNS SRV Record.
  final pulumi.Input<String?>? fqdn,

  /// The name of the DNS SRV Record. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A list of values that make up the SRV record. Each `record` block supports fields documented below.
  final pulumi.Input<List<SrvRecordRecord>?>? records,

  /// Specifies the resource group where the DNS Zone (parent resource) exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Time To Live (TTL) of the DNS record in seconds.
  final pulumi.Input<int?>? ttl,

  /// Specifies the DNS Zone where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdn': ?fqdn,
      'name': ?name,
      'records':
          ?pulumi.Input.mapOptionalInputValue<
            List<SrvRecordRecord>,
            List<Map<String, dynamic>>
          >(
            records,
            (value) =>
                pulumi.Input.encodeList<SrvRecordRecord, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'ttl': ?ttl,
      'zoneName': ?zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      records: pulumi.decodeOptionalInput(
        map['records'],
        (value) => pulumi.decodeObjectList(value, SrvRecordRecord.fromMap),
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
      zoneName: pulumi.decodeOptionalInput(
        map['zoneName'],
        pulumi.decodeString,
      ),
    );
  }
}
