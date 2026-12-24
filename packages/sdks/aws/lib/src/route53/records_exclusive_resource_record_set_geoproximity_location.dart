// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'records_exclusive_resource_record_set_geoproximity_location_coordinates.dart';

class const RecordsExclusiveResourceRecordSetGeoproximityLocation({
  /// AWS region of the resource where DNS traffic is directed to.
  final pulumi.Input<String?>? awsRegion,

  /// Increases or decreases the size of the geographic region from which Route 53 routes traffic to a resource.
  /// To expand the size of the geographic region from which Route 53 routes traffic to a resource, specify a positive integer from `1` to `99`.
  /// To shrink the size of the geographic region from which Route 53 routes traffic to a resource, specify a negative bias of `-1` to `-99`.
  /// See the [AWS documentation](https://docs.aws.amazon.com/Route53/latest/DeveloperGuide/routing-policy-geoproximity.html) for additional details.
  final pulumi.Input<int?>? bias,

  /// Coordinates for a geoproximity resource record.
  /// See `coordinates` below.
  final pulumi.Input<
    RecordsExclusiveResourceRecordSetGeoproximityLocationCoordinates?
  >?
  coordinates,

  /// AWS local zone group.
  /// Identify the Local Zones Group for a specific Local Zone by using the [`describe-availability-zones` CLI command](https://docs.aws.amazon.com/cli/latest/reference/ec2/describe-availability-zones.html).
  final pulumi.Input<String?>? localZoneGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsRegion': ?awsRegion,
      'bias': ?bias,
      'coordinates':
          ?pulumi.Input.mapOptionalInputValue<
            RecordsExclusiveResourceRecordSetGeoproximityLocationCoordinates,
            Map<String, dynamic>
          >(coordinates, (value) => value.toMap()),
      'localZoneGroup': ?localZoneGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsRegion: pulumi.decodeOptionalInput(
        map['awsRegion'],
        pulumi.decodeString,
      ),
      bias: pulumi.decodeOptionalInput(map['bias'], pulumi.decodeInt),
      coordinates: pulumi.decodeOptionalObjectInput(
        map['coordinates'],
        RecordsExclusiveResourceRecordSetGeoproximityLocationCoordinates
            .fromMap,
      ),
      localZoneGroup: pulumi.decodeOptionalInput(
        map['localZoneGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
