// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_lineage_v1_event_link.dart';

/// {@template pulumi_datalineage_v1_lineage_event_args_doc}
/// The set of arguments for LineageEvent.
/// {@endtemplate}
/// {@macro pulumi_datalineage_v1_lineage_event_args_doc}
class const LineageEventArgs({
  /// Optional. The end of the transformation which resulted in this lineage event. For streaming scenarios, it should be the end of the period from which the lineage is being reported.
  final pulumi.Input<String?>? endTime,

  /// Optional. List of source-target pairs. Can't contain more than 100 tuples.
  final pulumi.Input<List<GoogleCloudDatacatalogLineageV1EventLink>?>? links,
  final pulumi.Input<String?>? location,

  /// Immutable. The resource name of the lineage event. Format: `projects/{project}/locations/{location}/processes/{process}/runs/{run}/lineageEvents/{lineage_event}`. Can be specified or auto-assigned. {lineage_event} must be not longer than 200 characters and only contain characters in a set: `a-zA-Z0-9_-:.`
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> processId,
  final pulumi.Input<String?>? project,

  /// A unique identifier for this request. Restricted to 36 ASCII characters. A random UUID is recommended. This request is idempotent only if a `request_id` is provided.
  final pulumi.Input<String?>? requestId,
  required final pulumi.Input<String> runId,

  /// The beginning of the transformation which resulted in this lineage event. For streaming scenarios, it should be the beginning of the period from which the lineage is being reported.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'links':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDatacatalogLineageV1EventLink>,
            List<Map<String, dynamic>>
          >(
            links,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDatacatalogLineageV1EventLink,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'processId': processId,
      'project': ?project,
      'requestId': ?requestId,
      'runId': runId,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      links: pulumi.decodeOptionalInput(
        map['links'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDatacatalogLineageV1EventLink.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      processId: pulumi.decodeInput(map['processId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      runId: pulumi.decodeInput(map['runId'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
