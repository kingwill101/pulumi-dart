// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorLogDeliveryWorkerLogDeliveryS3({
  /// Name of the S3 bucket that is the destination for log delivery.
  final pulumi.Input<String?>? bucket,

  /// Whether connector logs get sent to the specified Amazon S3 destination.
  required final pulumi.Input<bool> enabled,

  /// S3 prefix that is the destination for log delivery.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'enabled': enabled,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
