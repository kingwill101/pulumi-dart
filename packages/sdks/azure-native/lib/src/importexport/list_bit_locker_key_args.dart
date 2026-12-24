// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_importexport_list_bit_locker_key_args_doc}
/// Arguments for listBitLockerKey.
/// {@endtemplate}
/// {@macro pulumi_importexport_list_bit_locker_key_args_doc}
class const ListBitLockerKeyArgs({
  /// The name of the import/export job.
  required final pulumi.Input<String> jobName,

  /// The resource group name uniquely identifies the resource group within the user subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobName': jobName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
