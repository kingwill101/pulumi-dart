// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_rollout_status_manifest_checkin_status.dart';
import 'extended_error_info.dart';

/// The status.
class const CustomRolloutPropertiesStatus({
  /// The completed regions.
  final pulumi.Input<List<String>?>? completedRegions,

  /// The failed or skipped regions.
  final pulumi.Input<Map<String, ExtendedErrorInfo>?>? failedOrSkippedRegions,

  /// The manifest checkin status.
  final pulumi.Input<CustomRolloutStatusManifestCheckinStatus?>?
  manifestCheckinStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completedRegions': ?completedRegions,
      'failedOrSkippedRegions':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ExtendedErrorInfo>,
            Map<String, Map<String, dynamic>>
          >(
            failedOrSkippedRegions,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ExtendedErrorInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'manifestCheckinStatus':
          ?pulumi.Input.mapOptionalInputValue<
            CustomRolloutStatusManifestCheckinStatus,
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
        (value) => pulumi.decodeObjectMap(value, ExtendedErrorInfo.fromMap),
      ),
      manifestCheckinStatus: pulumi.decodeOptionalObjectInput(
        map['manifestCheckinStatus'],
        CustomRolloutStatusManifestCheckinStatus.fromMap,
      ),
    );
  }
}
