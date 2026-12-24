// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_zone_resource_spec_location_type.dart';

/// Settings for resources attached as assets within a zone.
class const GoogleCloudDataplexV1ZoneResourceSpec({
  /// Immutable. The location type of the resources that are allowed to be attached to the assets within this zone.
  required final pulumi.Input<GoogleCloudDataplexV1ZoneResourceSpecLocationType>
  locationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locationType':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1ZoneResourceSpecLocationType,
            String
          >(locationType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationType: pulumi.decodeEnumInput(
        map['locationType'],
        GoogleCloudDataplexV1ZoneResourceSpecLocationType.fromValue,
      ),
    );
  }
}
