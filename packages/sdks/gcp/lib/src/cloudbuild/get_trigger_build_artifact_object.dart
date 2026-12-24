// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_trigger_build_artifact_object_timing.dart';

class const GetTriggerBuildArtifactObject({
  /// The Cloud Build location for the trigger.
  ///
  /// - - -
  required final pulumi.Input<String> location,

  /// Path globs used to match files in the build's workspace.
  required final pulumi.Input<List<String>> paths,

  /// Output only. Stores timing information for pushing all artifact objects.
  required final pulumi.Input<List<GetTriggerBuildArtifactObjectTiming>>
  timings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'paths': paths,
      'timings':
          pulumi.Input.mapInputValue<
            List<GetTriggerBuildArtifactObjectTiming>,
            List<Map<String, dynamic>>
          >(
            timings,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerBuildArtifactObjectTiming,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
      timings: pulumi.decodeInput(
        map['timings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTriggerBuildArtifactObjectTiming.fromMap,
        ),
      ),
    );
  }
}
