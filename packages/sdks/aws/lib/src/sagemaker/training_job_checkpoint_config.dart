// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobCheckpointConfig({
  /// Local path where checkpoints are written.
  final pulumi.Input<String?>? localPath,

  /// S3 URI where checkpoints are stored.
  required final pulumi.Input<String> s3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'localPath': ?localPath, 's3Uri': s3Uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localPath: pulumi.decodeOptionalInput(
        map['localPath'],
        pulumi.decodeString,
      ),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
    );
  }
}
