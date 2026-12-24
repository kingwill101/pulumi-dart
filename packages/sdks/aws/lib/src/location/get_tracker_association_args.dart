// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_location_get_tracker_association_get_tracker_association_args_doc}
/// Arguments for getTrackerAssociation.
/// {@endtemplate}
/// {@macro pulumi_location_get_tracker_association_get_tracker_association_args_doc}
class const GetTrackerAssociationArgs({
  /// ARN of the geofence collection associated to tracker resource.
  required final pulumi.Input<String> consumerArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the tracker resource associated with a geofence collection.
  required final pulumi.Input<String> trackerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerArn': consumerArn,
      'region': ?region,
      'trackerName': trackerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerArn: pulumi.decodeInput(map['consumerArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      trackerName: pulumi.decodeInput(map['trackerName'], pulumi.decodeString),
    );
  }
}
