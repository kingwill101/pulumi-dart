// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_other_cloud_starting_location_aws_location.dart';

class const PreventionDiscoveryConfigOtherCloudStartingLocation({
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDiscoveryConfigOtherCloudStartingLocationAwsLocation?
  >?
  awsLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsLocation':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigOtherCloudStartingLocationAwsLocation,
            Map<String, dynamic>
          >(awsLocation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsLocation: pulumi.decodeOptionalObjectInput(
        map['awsLocation'],
        PreventionDiscoveryConfigOtherCloudStartingLocationAwsLocation.fromMap,
      ),
    );
  }
}
