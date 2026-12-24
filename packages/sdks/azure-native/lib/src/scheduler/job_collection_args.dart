// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_collection_properties.dart';

/// {@template pulumi_scheduler_job_collection_args_doc}
/// The set of arguments for JobCollection.
/// {@endtemplate}
/// {@macro pulumi_scheduler_job_collection_args_doc}
class const JobCollectionArgs({
  /// The job collection name.
  final pulumi.Input<String?>? jobCollectionName,

  /// Gets or sets the storage account location.
  final pulumi.Input<String?>? location,

  /// Gets or sets the job collection resource name.
  final pulumi.Input<String?>? name,

  /// Gets or sets the job collection properties.
  final pulumi.Input<JobCollectionProperties?>? properties,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobCollectionName': ?jobCollectionName,
      'location': ?location,
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            JobCollectionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobCollectionName: pulumi.decodeOptionalInput(
        map['jobCollectionName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        JobCollectionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
