// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagegateway_upload_buffer_upload_buffer_args_doc}
/// The set of arguments for UploadBuffer.
/// {@endtemplate}
/// {@macro pulumi_storagegateway_upload_buffer_upload_buffer_args_doc}
class const UploadBufferArgs({
  /// Local disk identifier. For example, `pci-0000:03:00.0-scsi-0:0:0:0`.
  final pulumi.Input<String?>? diskId,

  /// Local disk path. For example, `/dev/nvme1n1`.
  final pulumi.Input<String?>? diskPath,

  /// ARN of the gateway.
  required final pulumi.Input<String> gatewayArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskId': ?diskId,
      'diskPath': ?diskPath,
      'gatewayArn': gatewayArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskId: pulumi.decodeOptionalInput(map['diskId'], pulumi.decodeString),
      diskPath: pulumi.decodeOptionalInput(
        map['diskPath'],
        pulumi.decodeString,
      ),
      gatewayArn: pulumi.decodeInput(map['gatewayArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
