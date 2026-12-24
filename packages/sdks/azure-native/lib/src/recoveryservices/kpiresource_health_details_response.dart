// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_health_details_response.dart';

/// KPI Resource Health Details
class const KPIResourceHealthDetailsResponse({
  /// Resource Health Status
  final pulumi.Input<List<ResourceHealthDetailsResponse>?>?
  resourceHealthDetails,

  /// Resource Health Status
  final pulumi.Input<String?>? resourceHealthStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceHealthDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceHealthDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            resourceHealthDetails,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceHealthDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceHealthStatus': ?resourceHealthStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceHealthDetails: pulumi.decodeOptionalInput(
        map['resourceHealthDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceHealthDetailsResponse.fromMap,
        ),
      ),
      resourceHealthStatus: pulumi.decodeOptionalInput(
        map['resourceHealthStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
