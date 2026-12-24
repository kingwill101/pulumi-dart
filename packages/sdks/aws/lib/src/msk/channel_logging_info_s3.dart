// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelLoggingInfoS3({
  /// Name of the Amazon S3 bucket that receives the logs.
  final pulumi.Input<String?>? bucket,

  /// Whether the Amazon S3 destination is enabled.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<bool> enabled,

  /// Prefix applied to the Amazon S3 log object keys.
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
