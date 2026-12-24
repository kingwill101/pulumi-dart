// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatedns_get_private_record_set_args_doc}
/// Arguments for getPrivateRecordSet.
/// {@endtemplate}
/// {@macro pulumi_privatedns_get_private_record_set_args_doc}
class const GetPrivateRecordSetArgs({
  /// The name of the DNS zone (without a terminating dot).
  required final pulumi.Input<String> privateZoneName,

  /// The type of DNS record in this record set.
  required final pulumi.Input<String> recordType,

  /// The name of the record set, relative to the name of the zone.
  required final pulumi.Input<String> relativeRecordSetName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateZoneName': privateZoneName,
      'recordType': recordType,
      'relativeRecordSetName': relativeRecordSetName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateZoneName: pulumi.decodeInput(
        map['privateZoneName'],
        pulumi.decodeString,
      ),
      recordType: pulumi.decodeInput(map['recordType'], pulumi.decodeString),
      relativeRecordSetName: pulumi.decodeInput(
        map['relativeRecordSetName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
