// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagegateway_working_storage_working_storage_args_doc}
/// The set of arguments for WorkingStorage.
/// {@endtemplate}
/// {@macro pulumi_storagegateway_working_storage_working_storage_args_doc}
class const WorkingStorageArgs({
  /// Local disk identifier. For example, `pci-0000:03:00.0-scsi-0:0:0:0`.
  required final pulumi.Input<String> diskId,

  /// ARN of the gateway.
  required final pulumi.Input<String> gatewayArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskId': diskId,
      'gatewayArn': gatewayArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskId: pulumi.decodeInput(map['diskId'], pulumi.decodeString),
      gatewayArn: pulumi.decodeInput(map['gatewayArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
