// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_rollout_status_manifest_checkin_status_response.dart';
import 'extended_error_info_response.dart';

/// The status.
class const CustomRolloutPropertiesStatusResponse({
  /// The completed regions.
  final pulumi.Input<List<String>?>? completedRegions,

  /// The failed or skipped regions.
  final pulumi.Input<Map<String, ExtendedErrorInfoResponse>?>?
  failedOrSkippedRegions,

  /// The manifest checkin status.
  final pulumi.Input<CustomRolloutStatusManifestCheckinStatusResponse?>?
  manifestCheckinStatus,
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
            CustomRolloutStatusManifestCheckinStatusResponse,
            Map<String, dynamic>
          >(manifestCheckinStatus, (value) => value.toMap()),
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
        CustomRolloutStatusManifestCheckinStatusResponse.fromMap,
      ),
    );
  }
}
