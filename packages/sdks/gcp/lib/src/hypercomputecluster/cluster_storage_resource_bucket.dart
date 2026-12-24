import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterStorageResourceBucket({
  /// Name of the bucket.
  final pulumi.Input<String?>? bucket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucket': ?bucket};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
    );
  }
}
