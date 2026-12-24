// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_discovery_starting_location_response.dart';

/// Project and scan location information. Only set when the parent is an org.
class const GooglePrivacyDlpV2OrgConfigResponse({
  /// The data to scan: folder, org, or project
  required final pulumi.Input<
    GooglePrivacyDlpV2DiscoveryStartingLocationResponse
  >
  location,

  /// The project that will run the scan. The DLP service account that exists within this project must have access to all resources that are profiled, and the Cloud DLP API must be enabled.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location':
          pulumi.Input.mapInputValue<
            GooglePrivacyDlpV2DiscoveryStartingLocationResponse,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'project': project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeObjectInput(
        map['location'],
        GooglePrivacyDlpV2DiscoveryStartingLocationResponse.fromMap,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
