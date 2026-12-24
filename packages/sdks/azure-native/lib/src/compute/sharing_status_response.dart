// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'regional_sharing_status_response.dart';

/// Sharing status of current gallery.
class const SharingStatusResponse({
  /// Aggregated sharing state of current gallery.
  required final pulumi.Input<String> aggregatedState,

  /// Summary of all regional sharing status.
  final pulumi.Input<List<RegionalSharingStatusResponse>?>? summary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregatedState': aggregatedState,
      'summary':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionalSharingStatusResponse>,
            List<Map<String, dynamic>>
          >(
            summary,
            (value) =>
                pulumi.Input.encodeList<
                  RegionalSharingStatusResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregatedState: pulumi.decodeInput(
        map['aggregatedState'],
        pulumi.decodeString,
      ),
      summary: pulumi.decodeOptionalInput(
        map['summary'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionalSharingStatusResponse.fromMap,
        ),
      ),
    );
  }
}
