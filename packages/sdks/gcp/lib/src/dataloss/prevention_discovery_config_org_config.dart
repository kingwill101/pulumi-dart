// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_org_config_location.dart';

class const PreventionDiscoveryConfigOrgConfig({
  /// The data to scan folder org or project
  /// Structure is documented below.
  final pulumi.Input<PreventionDiscoveryConfigOrgConfigLocation?>? location,

  /// The project that will run the scan. The DLP service account that exists within this project must have access to all resources that are profiled, and the cloud DLP API must be enabled.
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigOrgConfigLocation,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'projectId': ?projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalObjectInput(
        map['location'],
        PreventionDiscoveryConfigOrgConfigLocation.fromMap,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}
