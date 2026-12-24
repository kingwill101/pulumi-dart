// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_location_get_tracker_get_tracker_args_doc}
/// Arguments for getTracker.
/// {@endtemplate}
/// {@macro pulumi_location_get_tracker_get_tracker_args_doc}
class const GetTrackerArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags for the tracker.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of the tracker resource.
  required final pulumi.Input<String> trackerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'tags': ?tags,
      'trackerName': trackerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trackerName: pulumi.decodeInput(map['trackerName'], pulumi.decodeString),
    );
  }
}
