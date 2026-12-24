// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_details_response.dart';
import 'job_details_response.dart';
import 'system_data_response.dart';

/// Result data returned by getJob.
class const GetJobResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies the resource identifier of the job.
  final String? id,

  /// Specifies the job identity details
  final IdentityDetailsResponse? identity,

  /// Specifies the Azure location where the job is created.
  final String? location,

  /// Specifies the name of the job.
  final String? name,

  /// Specifies the job properties
  final JobDetailsResponse? properties,

  /// SystemData of ImportExport Jobs.
  final SystemDataResponse? systemData,

  /// Specifies the tags that are assigned to the job.
  final dynamic tags,

  /// Specifies the type of the job resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityDetailsResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        JobDetailsResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(map['tags'], (value) => value),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
