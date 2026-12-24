// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_incident_details.dart';
import 'connectivity.dart';
import 'error_detail_properties.dart';
import 'performance.dart';
import 'workload.dart';

/// Workload impact properties
class const WorkloadImpactProperties({
  /// Additional fields related to impact, applicable fields per resource type are list under /impactCategories API
  final pulumi.Input<dynamic>? additionalProperties,

  /// The ARM correlation ids, this is important field for control plane related impacts
  final pulumi.Input<List<String>?>? armCorrelationIds,

  /// Client incident details ex: incidentId , incident source
  final pulumi.Input<ClientIncidentDetails?>? clientIncidentDetails,

  /// Degree of confidence on the impact being a platform issue
  final pulumi.Input<dynamic>? confidenceLevel,

  /// Details about connectivity issue. Applicable when root resource causing the issue is not identified. For example, when a VM is impacted due to a network issue, the impacted resource is identified as the VM, but the root cause is the network. In such cases, the connectivity field will have the details about the network issue
  final pulumi.Input<Connectivity?>? connectivity,

  /// Time at which impact has ended
  final pulumi.Input<String?>? endDateTime,

  /// ARM error code and error message associated with the impact
  final pulumi.Input<ErrorDetailProperties?>? errorDetails,

  /// Category of the impact,  details can found from /impactCategories API
  required final pulumi.Input<String> impactCategory,

  /// A detailed description of the impact
  final pulumi.Input<String?>? impactDescription,

  /// Use this field to group impacts
  final pulumi.Input<String?>? impactGroupId,

  /// Azure resource id of the impacted resource
  required final pulumi.Input<String> impactedResourceId,

  /// Details about performance issue. Applicable for performance impacts.
  final pulumi.Input<List<Performance>?>? performance,

  /// Time at which impact was observed
  required final pulumi.Input<String> startDateTime,

  /// Information about the impacted workload
  final pulumi.Input<Workload?>? workload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'armCorrelationIds': ?armCorrelationIds,
      'clientIncidentDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ClientIncidentDetails,
            Map<String, dynamic>
          >(clientIncidentDetails, (value) => value.toMap()),
      'confidenceLevel': ?confidenceLevel,
      'connectivity':
          ?pulumi.Input.mapOptionalInputValue<
            Connectivity,
            Map<String, dynamic>
          >(connectivity, (value) => value.toMap()),
      'endDateTime': ?endDateTime,
      'errorDetails':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorDetailProperties,
            Map<String, dynamic>
          >(errorDetails, (value) => value.toMap()),
      'impactCategory': impactCategory,
      'impactDescription': ?impactDescription,
      'impactGroupId': ?impactGroupId,
      'impactedResourceId': impactedResourceId,
      'performance':
          ?pulumi.Input.mapOptionalInputValue<
            List<Performance>,
            List<Map<String, dynamic>>
          >(
            performance,
            (value) =>
                pulumi.Input.encodeList<Performance, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'startDateTime': startDateTime,
      'workload':
          ?pulumi.Input.mapOptionalInputValue<Workload, Map<String, dynamic>>(
            workload,
            (value) => value.toMap(),
          ),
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
        ClientIncidentDetails.fromMap,
      ),
      confidenceLevel: pulumi.decodeOptionalInput(
        map['confidenceLevel'],
        (value) => value,
      ),
      connectivity: pulumi.decodeOptionalObjectInput(
        map['connectivity'],
        Connectivity.fromMap,
      ),
      endDateTime: pulumi.decodeOptionalInput(
        map['endDateTime'],
        pulumi.decodeString,
      ),
      errorDetails: pulumi.decodeOptionalObjectInput(
        map['errorDetails'],
        ErrorDetailProperties.fromMap,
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
      impactedResourceId: pulumi.decodeInput(
        map['impactedResourceId'],
        pulumi.decodeString,
      ),
      performance: pulumi.decodeOptionalInput(
        map['performance'],
        (value) => pulumi.decodeObjectList(value, Performance.fromMap),
      ),
      startDateTime: pulumi.decodeInput(
        map['startDateTime'],
        pulumi.decodeString,
      ),
      workload: pulumi.decodeOptionalObjectInput(
        map['workload'],
        Workload.fromMap,
      ),
    );
  }
}
