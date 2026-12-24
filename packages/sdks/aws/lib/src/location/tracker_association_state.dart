// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TrackerAssociation resources.
class const TrackerAssociationState({
  /// ARN for the geofence collection to be associated to tracker resource. Used when you need to specify a resource across all AWS.
  final pulumi.Input<String?>? consumerArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the tracker resource to be associated with a geofence collection.
  final pulumi.Input<String?>? trackerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerArn': ?consumerArn,
      'region': ?region,
      'trackerName': ?trackerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerArn: pulumi.decodeOptionalInput(
        map['consumerArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      trackerName: pulumi.decodeOptionalInput(
        map['trackerName'],
        pulumi.decodeString,
      ),
    );
  }
}
