// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamProcessorOutputS3Destination({
  /// Name of the Amazon S3 bucket you want to associate with the streaming video project.
  final pulumi.Input<String?>? bucket,

  /// Prefix value of the location within the bucket that you want the information to be published to.
  final pulumi.Input<String?>? keyPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucket': ?bucket, 'keyPrefix': ?keyPrefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      keyPrefix: pulumi.decodeOptionalInput(
        map['keyPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
