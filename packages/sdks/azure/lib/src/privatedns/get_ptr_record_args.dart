// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatedns_get_ptr_record_get_ptr_record_args_doc}
/// Arguments for getPtrRecord.
/// {@endtemplate}
/// {@macro pulumi_privatedns_get_ptr_record_get_ptr_record_args_doc}
class const GetPtrRecordArgs({
  /// The name of the Private DNS PTR Record.
  required final pulumi.Input<String> name,

  /// Specifies the resource group where the Private DNS Zone (parent resource) exists.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the Private DNS Zone where the resource exists.
  required final pulumi.Input<String> zoneName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'zoneName': zoneName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      zoneName: pulumi.decodeInput(map['zoneName'], pulumi.decodeString),
    );
  }
}
