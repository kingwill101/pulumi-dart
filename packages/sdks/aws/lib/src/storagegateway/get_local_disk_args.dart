// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagegateway_get_local_disk_get_local_disk_args_doc}
/// Arguments for getLocalDisk.
/// {@endtemplate}
/// {@macro pulumi_storagegateway_get_local_disk_get_local_disk_args_doc}
class const GetLocalDiskArgs({
  /// Device node of the local disk to retrieve. For example, `/dev/sdb`.
  final pulumi.Input<String?>? diskNode,

  /// Device path of the local disk to retrieve. For example, `/dev/xvdb` or `/dev/nvme1n1`.
  final pulumi.Input<String?>? diskPath,

  /// ARN of the gateway.
  required final pulumi.Input<String> gatewayArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskNode': ?diskNode,
      'diskPath': ?diskPath,
      'gatewayArn': gatewayArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskNode: pulumi.decodeOptionalInput(
        map['diskNode'],
        pulumi.decodeString,
      ),
      diskPath: pulumi.decodeOptionalInput(
        map['diskPath'],
        pulumi.decodeString,
      ),
      gatewayArn: pulumi.decodeInput(map['gatewayArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
