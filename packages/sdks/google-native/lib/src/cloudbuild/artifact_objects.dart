// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Files in the workspace to upload to Cloud Storage upon successful completion of all build steps.
class const ArtifactObjects({
  /// Cloud Storage bucket and optional object path, in the form "gs://bucket/path/to/somewhere/". (see [Bucket Name Requirements](https://cloud.google.com/storage/docs/bucket-naming#requirements)). Files in the workspace matching any path pattern will be uploaded to Cloud Storage with this location as a prefix.
  final pulumi.Input<String?>? location,

  /// Path globs used to match files in the build's workspace.
  final pulumi.Input<List<String>?>? paths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': ?location, 'paths': ?paths};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
