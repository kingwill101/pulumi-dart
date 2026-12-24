// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sap_landscape_monitor_sid_mapping_response.dart';

/// Gets or sets the SID groupings by landscape and Environment.
class const SapLandscapeMonitorPropertiesGroupingResponse({
  /// Gets or sets the list of landscape to SID mappings.
  final pulumi.Input<List<SapLandscapeMonitorSidMappingResponse>?>? landscape,

  /// Gets or sets the list of Sap Applications to SID mappings.
  final pulumi.Input<List<SapLandscapeMonitorSidMappingResponse>?>?
  sapApplication,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'landscape':
          ?pulumi.Input.mapOptionalInputValue<
            List<SapLandscapeMonitorSidMappingResponse>,
            List<Map<String, dynamic>>
          >(
            landscape,
            (value) =>
                pulumi.Input.encodeList<
                  SapLandscapeMonitorSidMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sapApplication':
          ?pulumi.Input.mapOptionalInputValue<
            List<SapLandscapeMonitorSidMappingResponse>,
            List<Map<String, dynamic>>
          >(
            sapApplication,
            (value) =>
                pulumi.Input.encodeList<
                  SapLandscapeMonitorSidMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      landscape: pulumi.decodeOptionalInput(
        map['landscape'],
        (value) => pulumi.decodeObjectList(
          value,
          SapLandscapeMonitorSidMappingResponse.fromMap,
        ),
      ),
      sapApplication: pulumi.decodeOptionalInput(
        map['sapApplication'],
        (value) => pulumi.decodeObjectList(
          value,
          SapLandscapeMonitorSidMappingResponse.fromMap,
        ),
      ),
    );
  }
}
