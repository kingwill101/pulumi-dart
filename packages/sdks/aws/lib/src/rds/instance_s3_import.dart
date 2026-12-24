// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceS3Import({
  /// Bucket name where your backup is stored.
  required final pulumi.Input<String> bucketName,

  /// Can be blank, but is the path to your backup.
  final pulumi.Input<String?>? bucketPrefix,

  /// Role applied to load the data.
  required final pulumi.Input<String> ingestionRole,

  /// Source engine for the backup.
  required final pulumi.Input<String> sourceEngine,

  /// Version of the source engine used to make the backup.
  required final pulumi.Input<String> sourceEngineVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'bucketPrefix': ?bucketPrefix,
      'ingestionRole': ingestionRole,
      'sourceEngine': sourceEngine,
      'sourceEngineVersion': sourceEngineVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      bucketPrefix: pulumi.decodeOptionalInput(
        map['bucketPrefix'],
        pulumi.decodeString,
      ),
      ingestionRole: pulumi.decodeInput(
        map['ingestionRole'],
        pulumi.decodeString,
      ),
      sourceEngine: pulumi.decodeInput(
        map['sourceEngine'],
        pulumi.decodeString,
      ),
      sourceEngineVersion: pulumi.decodeInput(
        map['sourceEngineVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
