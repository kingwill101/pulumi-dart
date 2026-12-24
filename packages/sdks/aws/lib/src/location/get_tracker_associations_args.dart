// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_location_get_tracker_associations_get_tracker_associations_args_doc}
/// Arguments for getTrackerAssociations.
/// {@endtemplate}
/// {@macro pulumi_location_get_tracker_associations_get_tracker_associations_args_doc}
class const GetTrackerAssociationsArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the tracker resource associated with a geofence collection.
  required final pulumi.Input<String> trackerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region, 'trackerName': trackerName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      trackerName: pulumi.decodeInput(map['trackerName'], pulumi.decodeString),
    );
  }
}
