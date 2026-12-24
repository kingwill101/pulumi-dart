// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_incident_details_response.dart';
import 'connectivity_response.dart';
import 'error_detail_properties_response.dart';
import 'performance_response.dart';
import 'workload_response.dart';

/// Workload impact properties
class const WorkloadImpactPropertiesResponse({
  /// Additional fields related to impact, applicable fields per resource type are list under /impactCategories API
  final pulumi.Input<dynamic>? additionalProperties,

  /// The ARM correlation ids, this is important field for control plane related impacts
  final pulumi.Input<List<String>?>? armCorrelationIds,

  /// Client incident details ex: incidentId , incident source
  final pulumi.Input<ClientIncidentDetailsResponse?>? clientIncidentDetails,

  /// Degree of confidence on the impact being a platform issue
  final pulumi.Input<String?>? confidenceLevel,

  /// Details about connectivity issue. Applicable when root resource causing the issue is not identified. For example, when a VM is impacted due to a network issue, the impacted resource is identified as the VM, but the root cause is the network. In such cases, the connectivity field will have the details about the network issue
  final pulumi.Input<ConnectivityResponse?>? connectivity,

  /// Time at which impact has ended
  final pulumi.Input<String?>? endDateTime,

  /// ARM error code and error message associated with the impact
  final pulumi.Input<ErrorDetailPropertiesResponse?>? errorDetails,

  /// Category of the impact,  details can found from /impactCategories API
  required final pulumi.Input<String> impactCategory,

  /// A detailed description of the impact
  final pulumi.Input<String?>? impactDescription,

  /// Use this field to group impacts
  final pulumi.Input<String?>? impactGroupId,

  /// Unique ID of the impact (UUID)
  required final pulumi.Input<String> impactUniqueId,

  /// Azure resource id of the impacted resource
  required final pulumi.Input<String> impactedResourceId,

  /// Details about performance issue. Applicable for performance impacts.
  final pulumi.Input<List<PerformanceResponse>?>? performance,

  /// Resource provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// Time at which impact is reported
  required final pulumi.Input<String> reportedTimeUtc,

  /// Time at which impact was observed
  required final pulumi.Input<String> startDateTime,

  /// Information about the impacted workload
  final pulumi.Input<WorkloadResponse?>? workload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'armCorrelationIds': ?armCorrelationIds,
      'clientIncidentDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ClientIncidentDetailsResponse,
            Map<String, dynamic>
          >(clientIncidentDetails, (value) => value.toMap()),
      'confidenceLevel': ?confidenceLevel,
      'connectivity':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectivityResponse,
            Map<String, dynamic>
          >(connectivity, (value) => value.toMap()),
      'endDateTime': ?endDateTime,
      'errorDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorDetailPropertiesResponse,
            Map<String, dynamic>
          >(errorDetails, (value) => value.toMap()),
      'impactCategory': impactCategory,
      'impactDescription': ?impactDescription,
      'impactGroupId': ?impactGroupId,
      'impactUniqueId': impactUniqueId,
      'impactedResourceId': impactedResourceId,
      'performance':
          ?pulumi.Input.mapOptionalInputValue<
            List<PerformanceResponse>,
            List<Map<String, dynamic>>
          >(
            performance,
            (value) =>
                pulumi.Input.encodeList<
                  PerformanceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'reportedTimeUtc': reportedTimeUtc,
      'startDateTime': startDateTime,
      'workload':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadResponse,
            Map<String, dynamic>
          >(workload, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeOptionalInput(
        map['additionalProperties'],
        (value) => value,
      ),
      armCorrelationIds: pulumi.decodeOptionalInput(
        map['armCorrelationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientIncidentDetails: pulumi.decodeOptionalObjectInput(
        map['clientIncidentDetails'],
        ClientIncidentDetailsResponse.fromMap,
      ),
      confidenceLevel: pulumi.decodeOptionalInput(
        map['confidenceLevel'],
        pulumi.decodeString,
      ),
      connectivity: pulumi.decodeOptionalObjectInput(
        map['connectivity'],
        ConnectivityResponse.fromMap,
      ),
      endDateTime: pulumi.decodeOptionalInput(
        map['endDateTime'],
        pulumi.decodeString,
      ),
      errorDetails: pulumi.decodeOptionalObjectInput(
        map['errorDetails'],
        ErrorDetailPropertiesResponse.fromMap,
      ),
      impactCategory: pulumi.decodeInput(
        map['impactCategory'],
        pulumi.decodeString,
      ),
      impactDescription: pulumi.decodeOptionalInput(
        map['impactDescription'],
        pulumi.decodeString,
      ),
      impactGroupId: pulumi.decodeOptionalInput(
        map['impactGroupId'],
        pulumi.decodeString,
      ),
      impactUniqueId: pulumi.decodeInput(
        map['impactUniqueId'],
        pulumi.decodeString,
      ),
      impactedResourceId: pulumi.decodeInput(
        map['impactedResourceId'],
        pulumi.decodeString,
      ),
      performance: pulumi.decodeOptionalInput(
        map['performance'],
        (value) => pulumi.decodeObjectList(value, PerformanceResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reportedTimeUtc: pulumi.decodeInput(
        map['reportedTimeUtc'],
        pulumi.decodeString,
      ),
      startDateTime: pulumi.decodeInput(
        map['startDateTime'],
        pulumi.decodeString,
      ),
      workload: pulumi.decodeOptionalObjectInput(
        map['workload'],
        WorkloadResponse.fromMap,
      ),
    );
  }
}
