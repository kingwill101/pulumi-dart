// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'time_span_response.dart';

/// Files in the workspace to upload to Cloud Storage upon successful completion of all build steps.
class const ArtifactObjectsResponse({
  /// Cloud Storage bucket and optional object path, in the form "gs://bucket/path/to/somewhere/". (see [Bucket Name Requirements](https://cloud.google.com/storage/docs/bucket-naming#requirements)). Files in the workspace matching any path pattern will be uploaded to Cloud Storage with this location as a prefix.
  required final pulumi.Input<String> location,

  /// Path globs used to match files in the build's workspace.
  required final pulumi.Input<List<String>> paths,

  /// Stores timing information for pushing all artifact objects.
  required final pulumi.Input<TimeSpanResponse> timing,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'paths': paths,
      'timing':
          pulumi.Input.mapInputValue<TimeSpanResponse, Map<String, dynamic>>(
            timing,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timing: pulumi.decodeObjectInput(map['timing'], TimeSpanResponse.fromMap),
    );
  }
}
