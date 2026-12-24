// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_rollout_status_manifest_checkin_status_response.dart';
import 'extended_error_info_response.dart';

/// The default rollout status.
class const DefaultRolloutPropertiesStatusResponse({
  /// The completed regions.
  final pulumi.Input<List<String>?>? completedRegions,

  /// The failed or skipped regions.
  final pulumi.Input<Map<String, ExtendedErrorInfoResponse>?>?
  failedOrSkippedRegions,

  /// The manifest checkin status.
  final pulumi.Input<DefaultRolloutStatusManifestCheckinStatusResponse?>?
  manifestCheckinStatus,

  /// The next traffic region.
  final pulumi.Input<String?>? nextTrafficRegion,

  /// The next traffic region scheduled time.
  final pulumi.Input<String?>? nextTrafficRegionScheduledTime,

  /// The subscription reregistration result.
  final pulumi.Input<String?>? subscriptionReregistrationResult,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completedRegions': ?completedRegions,
      'failedOrSkippedRegions':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ExtendedErrorInfoResponse>,
            Map<String, Map<String, dynamic>>
          >(
            failedOrSkippedRegions,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ExtendedErrorInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'manifestCheckinStatus':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRolloutStatusManifestCheckinStatusResponse,
            Map<String, dynamic>
          >(manifestCheckinStatus, (value) => value.toMap()),
      'nextTrafficRegion': ?nextTrafficRegion,
      'nextTrafficRegionScheduledTime': ?nextTrafficRegionScheduledTime,
      'subscriptionReregistrationResult': ?subscriptionReregistrationResult,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completedRegions: pulumi.decodeOptionalInput(
        map['completedRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      failedOrSkippedRegions: pulumi.decodeOptionalInput(
        map['failedOrSkippedRegions'],
        (value) =>
            pulumi.decodeObjectMap(value, ExtendedErrorInfoResponse.fromMap),
      ),
      manifestCheckinStatus: pulumi.decodeOptionalObjectInput(
        map['manifestCheckinStatus'],
        DefaultRolloutStatusManifestCheckinStatusResponse.fromMap,
      ),
      nextTrafficRegion: pulumi.decodeOptionalInput(
        map['nextTrafficRegion'],
        pulumi.decodeString,
      ),
      nextTrafficRegionScheduledTime: pulumi.decodeOptionalInput(
        map['nextTrafficRegionScheduledTime'],
        pulumi.decodeString,
      ),
      subscriptionReregistrationResult: pulumi.decodeOptionalInput(
        map['subscriptionReregistrationResult'],
        pulumi.decodeString,
      ),
    );
  }
}
