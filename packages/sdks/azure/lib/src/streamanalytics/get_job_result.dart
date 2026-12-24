// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_identity.dart';

/// Result data returned by getJob.
class const GetJobResult({
  /// The compatibility level for this job.
  final String? compatibilityLevel,

  /// The Data Locale of the Job.
  final String? dataLocale,

  /// The maximum tolerable delay in seconds where events arriving late could be included.
  final int? eventsLateArrivalMaxDelayInSeconds,

  /// The maximum tolerable delay in seconds where out-of-order events can be adjusted to be back in order.
  final int? eventsOutOfOrderMaxDelayInSeconds,

  /// The policy which should be applied to events which arrive out of order in the input event stream.
  final String? eventsOutOfOrderPolicy,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetJobIdentity>? identities,

  /// The Job ID assigned by the Stream Analytics Job.
  final String? jobId,

  /// The time at which the Stream Analytics job last produced an output.
  final String? lastOutputTime,

  /// The Azure location where the Stream Analytics Job exists.
  final String? location,
  final String? name,

  /// The policy which should be applied to events which arrive at the output and cannot be written to the external storage due to being malformed (such as missing column values, column values of wrong type or size).
  final String? outputErrorPolicy,
  final String? resourceGroupName,

  /// The SKU Name to use for the Stream Analytics Job.
  final String? skuName,

  /// The starting mode set for this Stream Analytics Job.
  final String? startMode,

  /// The time at which this Stream Analytics Job was scheduled to start.
  final String? startTime,

  /// The number of streaming units that this Stream Analytics Job uses.
  final int? streamingUnits,

  /// The query that will be run in this Stream Analytics Job, [written in Stream Analytics Query Language (SAQL)](https://msdn.microsoft.com/library/azure/dn834998).
  final String? transformationQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compatibilityLevel': ?compatibilityLevel,
      'dataLocale': ?dataLocale,
      'eventsLateArrivalMaxDelayInSeconds': ?eventsLateArrivalMaxDelayInSeconds,
      'eventsOutOfOrderMaxDelayInSeconds': ?eventsOutOfOrderMaxDelayInSeconds,
      'eventsOutOfOrderPolicy': ?eventsOutOfOrderPolicy,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetJobIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'jobId': ?jobId,
      'lastOutputTime': ?lastOutputTime,
      'location': ?location,
      'name': ?name,
      'outputErrorPolicy': ?outputErrorPolicy,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'startMode': ?startMode,
      'startTime': ?startTime,
      'streamingUnits': ?streamingUnits,
      'transformationQuery': ?transformationQuery,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compatibilityLevel: pulumi.decodeOptional(
        map['compatibilityLevel'],
        pulumi.decodeString,
      ),
      dataLocale: pulumi.decodeOptional(map['dataLocale'], pulumi.decodeString),
      eventsLateArrivalMaxDelayInSeconds: pulumi.decodeOptional(
        map['eventsLateArrivalMaxDelayInSeconds'],
        pulumi.decodeInt,
      ),
      eventsOutOfOrderMaxDelayInSeconds: pulumi.decodeOptional(
        map['eventsOutOfOrderMaxDelayInSeconds'],
        pulumi.decodeInt,
      ),
      eventsOutOfOrderPolicy: pulumi.decodeOptional(
        map['eventsOutOfOrderPolicy'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetJobIdentity.fromMap),
      ),
      jobId: pulumi.decodeOptional(map['jobId'], pulumi.decodeString),
      lastOutputTime: pulumi.decodeOptional(
        map['lastOutputTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputErrorPolicy: pulumi.decodeOptional(
        map['outputErrorPolicy'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      startMode: pulumi.decodeOptional(map['startMode'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      streamingUnits: pulumi.decodeOptional(
        map['streamingUnits'],
        pulumi.decodeInt,
      ),
      transformationQuery: pulumi.decodeOptional(
        map['transformationQuery'],
        pulumi.decodeString,
      ),
    );
  }
}
