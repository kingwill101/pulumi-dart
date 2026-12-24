// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The information of the target OS to be tested.
class const TargetOSInfoResponse({
  /// Specifies the baseline OSs to be tested.
  final pulumi.Input<List<String>?>? baselineOSs,

  /// Insider Channel Ids. Only used for feature update.
  final pulumi.Input<List<String>?>? insiderChannelIds,

  /// Specifies the OS update type to test against, e.g., 'Security updates' or 'Feature updates'.
  required final pulumi.Input<String> osUpdateType,

  /// Specifies the ids of the target OSs from Custom Images to be tested.
  final pulumi.Input<List<String>?>? targetOSImageIds,

  /// Specifies the target OSs to be tested.
  final pulumi.Input<List<String>?>? targetOSs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baselineOSs': ?baselineOSs,
      'insiderChannelIds': ?insiderChannelIds,
      'osUpdateType': osUpdateType,
      'targetOSImageIds': ?targetOSImageIds,
      'targetOSs': ?targetOSs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baselineOSs: pulumi.decodeOptionalInput(
        map['baselineOSs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      insiderChannelIds: pulumi.decodeOptionalInput(
        map['insiderChannelIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      osUpdateType: pulumi.decodeInput(
        map['osUpdateType'],
        pulumi.decodeString,
      ),
      targetOSImageIds: pulumi.decodeOptionalInput(
        map['targetOSImageIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetOSs: pulumi.decodeOptionalInput(
        map['targetOSs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
