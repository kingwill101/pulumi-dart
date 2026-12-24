// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_records_resource_record_set_geoproximity_location_coordinates.dart';

class const GetRecordsResourceRecordSetGeoproximityLocation({
  /// The AWS Region the resource you are directing DNS traffic to, is in.
  required final pulumi.Input<String> awsRegion,

  /// The bias increases or decreases the size of the geographic region from which Route 53 routes traffic to a resource.
  required final pulumi.Input<int> bias,

  /// Contains the longitude and latitude for a geographic region.
  required final pulumi.Input<
    GetRecordsResourceRecordSetGeoproximityLocationCoordinates
  >
  coordinates,

  /// An AWS Local Zone Group.
  required final pulumi.Input<String> localZoneGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsRegion': awsRegion,
      'bias': bias,
      'coordinates':
          pulumi.Input.mapInputValue<
            GetRecordsResourceRecordSetGeoproximityLocationCoordinates,
            Map<String, dynamic>
          >(coordinates, (value) => value.toMap()),
      'localZoneGroup': localZoneGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsRegion: pulumi.decodeInput(map['awsRegion'], pulumi.decodeString),
      bias: pulumi.decodeInput(map['bias'], pulumi.decodeInt),
      coordinates: pulumi.decodeObjectInput(
        map['coordinates'],
        GetRecordsResourceRecordSetGeoproximityLocationCoordinates.fromMap,
      ),
      localZoneGroup: pulumi.decodeInput(
        map['localZoneGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
