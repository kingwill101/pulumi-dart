// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuestPoliciesRecipeArtifactGcs({
  /// Bucket of the Google Cloud Storage object. Given an example URL: https://storage.googleapis.com/my-bucket/foo/bar#1234567
  /// this value would be my-bucket.
  final pulumi.Input<String?>? bucket,

  /// Must be provided if allowInsecure is false. Generation number of the Google Cloud Storage object.
  /// https://storage.googleapis.com/my-bucket/foo/bar#1234567 this value would be 1234567.
  final pulumi.Input<int?>? generation,

  /// Name of the Google Cloud Storage object. Given an example URL: https://storage.googleapis.com/my-bucket/foo/bar#1234567
  /// this value would be foo/bar.
  final pulumi.Input<String?>? object_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'generation': ?generation,
      'object': ?object_,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeInt,
      ),
      object_: pulumi.decodeOptionalInput(map['object'], pulumi.decodeString),
    );
  }
}
