// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionConfigurationDistributionS3ExportConfiguration({
  /// The disk image format of the exported image (`RAW`, `VHD`, or `VMDK`)
  required final pulumi.Input<String> diskImageFormat,

  /// The name of the IAM role to use for exporting.
  required final pulumi.Input<String> roleName,

  /// The name of the S3 bucket to store the exported image in. The bucket needs to exist before the export configuration is created.
  required final pulumi.Input<String> s3Bucket,

  /// The prefix for the exported image.
  final pulumi.Input<String?>? s3Prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskImageFormat': diskImageFormat,
      'roleName': roleName,
      's3Bucket': s3Bucket,
      's3Prefix': ?s3Prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskImageFormat: pulumi.decodeInput(
        map['diskImageFormat'],
        pulumi.decodeString,
      ),
      roleName: pulumi.decodeInput(map['roleName'], pulumi.decodeString),
      s3Bucket: pulumi.decodeInput(map['s3Bucket'], pulumi.decodeString),
      s3Prefix: pulumi.decodeOptionalInput(
        map['s3Prefix'],
        pulumi.decodeString,
      ),
    );
  }
}
