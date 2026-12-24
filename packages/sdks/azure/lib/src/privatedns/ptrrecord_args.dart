// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatedns_p_trrecord_ptrrecord_args_doc}
/// The set of arguments for PTRRecord.
/// {@endtemplate}
/// {@macro pulumi_privatedns_p_trrecord_ptrrecord_args_doc}
class const PTRRecordArgs({
  /// The name of the DNS PTR Record. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// List of Fully Qualified Domain Names.
  required final pulumi.Input<List<String>> records,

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
      'records': records,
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
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
