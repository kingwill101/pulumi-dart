// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_scheduler_get_job_collection_args_doc}
/// Arguments for getJobCollection.
/// {@endtemplate}
/// {@macro pulumi_scheduler_get_job_collection_args_doc}
class const GetJobCollectionArgs({
  /// The job collection name.
  required final pulumi.Input<String> jobCollectionName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobCollectionName': jobCollectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobCollectionName: pulumi.decodeInput(
        map['jobCollectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
