// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_build_artifacts_objects_timing.dart';

class const TriggerBuildArtifactsObjects({
  /// Cloud Storage bucket and optional object path, in the form "gs://bucket/path/to/somewhere/".
  /// Files in the workspace matching any path pattern will be uploaded to Cloud Storage with
  /// this location as a prefix.
  final pulumi.Input<String?>? location,

  /// Path globs used to match files in the build's workspace.
  final pulumi.Input<List<String>?>? paths,

  /// (Output)
  /// Output only. Stores timing information for pushing all artifact objects.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedBuildArtifactsObjectsTiming"&gt;&lt;/a&gt;The `timing` block contains:
  final pulumi.Input<List<TriggerBuildArtifactsObjectsTiming>?>? timings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'paths': ?paths,
      'timings':
          ?pulumi.Input.mapOptionalInputValue<
            List<TriggerBuildArtifactsObjectsTiming>,
            List<Map<String, dynamic>>
          >(
            timings,
            (value) =>
                pulumi.Input.encodeList<
                  TriggerBuildArtifactsObjectsTiming,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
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
      timings: pulumi.decodeOptionalInput(
        map['timings'],
        (value) => pulumi.decodeObjectList(
          value,
          TriggerBuildArtifactsObjectsTiming.fromMap,
        ),
      ),
    );
  }
}
