// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScriptStorageLocation({
  /// Name of your S3 bucket.
  required final pulumi.Input<String> bucket,

  /// Name of the zip file containing your script files.
  required final pulumi.Input<String> key,

  /// Specific version of the file. If not set, the latest version of the file is retrieved.
  final pulumi.Input<String?>? objectVersion,

  /// ARN of the access role that allows Amazon GameLift to access your S3 bucket.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'key': key,
      'objectVersion': ?objectVersion,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      objectVersion: pulumi.decodeOptionalInput(
        map['objectVersion'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
