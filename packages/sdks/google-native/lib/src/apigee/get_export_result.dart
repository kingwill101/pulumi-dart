// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getExport.
class const GetExportResult({
  /// Time the export job was created.
  final String? created,

  /// Name of the datastore that is the destination of the export job [datastore]
  final String? datastoreName,

  /// Description of the export job.
  final String? description,

  /// Error is set when export fails
  final String? error,

  /// Execution time for this export job. If the job is still in progress, it will be set to the amount of time that has elapsed since`created`, in seconds. Else, it will set to (`updated` - `created`), in seconds.
  final String? executionTime,

  /// Display name of the export job.
  final String? name,

  /// Self link of the export job. A URI that can be used to retrieve the status of an export job. Example: `/organizations/myorg/environments/myenv/analytics/exports/9cfc0d85-0f30-46d6-ae6f-318d0cb961bd`
  final String? self,

  /// Status of the export job. Valid values include `enqueued`, `running`, `completed`, and `failed`.
  final String? state,

  /// Time the export job was last updated.
  final String? updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': ?created,
      'datastoreName': ?datastoreName,
      'description': ?description,
      'error': ?error,
      'executionTime': ?executionTime,
      'name': ?name,
      'self': ?self,
      'state': ?state,
      'updated': ?updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      datastoreName: pulumi.decodeOptional(
        map['datastoreName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeOptional(map['error'], pulumi.decodeString),
      executionTime: pulumi.decodeOptional(
        map['executionTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      self: pulumi.decodeOptional(map['self'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updated: pulumi.decodeOptional(map['updated'], pulumi.decodeString),
    );
  }
}
