// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventActionActionExportRevisionToS3RevisionDestination({
  /// The S3 bucket where the revision will be exported.
  required final pulumi.Input<String> bucket,

  /// Pattern for naming revisions in the S3 bucket.
  /// Defaults to `${Revision.CreatedAt}/${Asset.Name}`.
  final pulumi.Input<String?>? keyPattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucket': bucket, 'keyPattern': ?keyPattern};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      keyPattern: pulumi.decodeOptionalInput(
        map['keyPattern'],
        pulumi.decodeString,
      ),
    );
  }
}
