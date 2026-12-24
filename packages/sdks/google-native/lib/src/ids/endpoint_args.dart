// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_severity.dart';

/// {@template pulumi_ids_v1_endpoint_args_doc}
/// The set of arguments for Endpoint.
/// {@endtemplate}
/// {@macro pulumi_ids_v1_endpoint_args_doc}
class const EndpointArgs({
  /// User-provided description of the endpoint
  final pulumi.Input<String?>? description,

  /// Required. The endpoint identifier. This will be part of the endpoint's resource name. This value must start with a lowercase letter followed by up to 62 lowercase letters, numbers, or hyphens, and cannot end with a hyphen. Values that do not match this pattern will trigger an INVALID_ARGUMENT error.
  required final pulumi.Input<String> endpointId,

  /// The labels of the endpoint.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// The fully qualified URL of the network to which the IDS Endpoint is attached.
  required final pulumi.Input<String> network,
  final pulumi.Input<String?>? project,

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Lowest threat severity that this endpoint will alert on.
  required final pulumi.Input<EndpointSeverity> severity,

  /// List of threat IDs to be excepted from generating alerts.
  final pulumi.Input<List<String>?>? threatExceptions,

  /// Whether the endpoint should report traffic logs in addition to threat logs.
  final pulumi.Input<bool?>? trafficLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'endpointId': endpointId,
      'labels': ?labels,
      'location': ?location,
      'network': network,
      'project': ?project,
      'requestId': ?requestId,
      'severity': pulumi.Input.mapInputValue<EndpointSeverity, String>(
        severity,
        (value) => value.wireValue,
      ),
      'threatExceptions': ?threatExceptions,
      'trafficLogs': ?trafficLogs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpointId: pulumi.decodeInput(map['endpointId'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeEnumInput(
        map['severity'],
        EndpointSeverity.fromValue,
      ),
      threatExceptions: pulumi.decodeOptionalInput(
        map['threatExceptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trafficLogs: pulumi.decodeOptionalInput(
        map['trafficLogs'],
        pulumi.decodeBool,
      ),
    );
  }
}
