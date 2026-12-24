// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_proofpoint_on_demand_settings_authentication.dart';

class const FeedDetailsProofpointOnDemandSettings({
  /// HTTP header based authentication.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsProofpointOnDemandSettingsAuthentication?>?
  authentication,

  /// Cluster ID.
  final pulumi.Input<String?>? clusterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsProofpointOnDemandSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'clusterId': ?clusterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsProofpointOnDemandSettingsAuthentication.fromMap,
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
    );
  }
}
