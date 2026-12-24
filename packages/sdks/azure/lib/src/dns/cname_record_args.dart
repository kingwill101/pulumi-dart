// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dns_c_name_record_cname_record_args_doc}
/// The set of arguments for CNameRecord.
/// {@endtemplate}
/// {@macro pulumi_dns_c_name_record_cname_record_args_doc}
class const CNameRecordArgs({
  /// The name of the DNS CNAME Record. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The target of the CNAME.
  final pulumi.Input<String?>? record,

  /// Specifies the resource group where the DNS Zone (parent resource) exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  ///
  /// &gt; **Note:** either `record` OR `targetResourceId` must be specified, but not both.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Azure resource id of the target object. Conflicts with `record`.
  final pulumi.Input<String?>? targetResourceId,

  /// The Time To Live (TTL) of the DNS record in seconds.
  required final pulumi.Input<int> ttl,

  /// Specifies the DNS Zone where the resource exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'record': ?record,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'targetResourceId': ?targetResourceId,
      'ttl': ttl,
      'zoneName': zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      record: pulumi.decodeOptionalInput(map['record'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceId: pulumi.decodeOptionalInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeInt),
      zoneName: pulumi.decodeInput(map['zoneName'], pulumi.decodeString),
    );
  }
}
