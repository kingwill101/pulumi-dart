// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_schedule_response.dart';

/// Result data returned by getJob.
class GetJobResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// User-defined description of the job.
  final String? description;

  /// Resource ID.
  final String? id;

  /// Resource name.
  final String? name;

  /// Schedule properties of the job.
  final JobScheduleResponse? schedule;

  /// Resource type.
  final String? type;

  /// The job version number.
  final int? version;

  /// Creates a new [GetJobResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [description] User-defined description of the job.
  /// [id] Resource ID.
  /// [name] Resource name.
  /// [schedule] Schedule properties of the job.
  /// [type] Resource type.
  /// [version] The job version number.
  new({
    this.azureApiVersion,
    String? description,
    this.id,
    this.name,
    this.schedule,
    this.type,
    this.version,
  }) : description = description ?? '';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'schedule': ?schedule?.toMap(),
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      schedule: pulumi.decodeNullableObject(
        map['schedule'],
        JobScheduleResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
    );
  }
}
