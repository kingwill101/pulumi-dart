// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dns_get_record_set_args_doc}
/// Arguments for getRecordSet.
/// {@endtemplate}
/// {@macro pulumi_dns_get_record_set_args_doc}
class const GetRecordSetArgs({
  /// The type of DNS record in this record set.
  required final pulumi.Input<String> recordType,

  /// The name of the record set, relative to the name of the zone.
  required final pulumi.Input<String> relativeRecordSetName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the DNS zone (without a terminating dot).
  required final pulumi.Input<String> zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recordType': recordType,
      'relativeRecordSetName': relativeRecordSetName,
      'resourceGroupName': resourceGroupName,
      'zoneName': zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recordType: pulumi.decodeInput(map['recordType'], pulumi.decodeString),
      relativeRecordSetName: pulumi.decodeInput(
        map['relativeRecordSetName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      zoneName: pulumi.decodeInput(map['zoneName'], pulumi.decodeString),
    );
  }
}
