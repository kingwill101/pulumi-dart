// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_agent_identity.dart';
import 'sku.dart';

/// {@template pulumi_sql_job_agent_args_doc}
/// The set of arguments for JobAgent.
/// {@endtemplate}
/// {@macro pulumi_sql_job_agent_args_doc}
class const JobAgentArgs({
  /// Resource ID of the database to store job metadata in.
  required final pulumi.Input<String> databaseId,

  /// The identity of the job agent.
  final pulumi.Input<JobAgentIdentity?>? identity,

  /// The name of the job agent to be created or updated.
  final pulumi.Input<String?>? jobAgentName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The name and tier of the SKU.
  final pulumi.Input<Sku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseId': databaseId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            JobAgentIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'jobAgentName': ?jobAgentName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        JobAgentIdentity.fromMap,
      ),
      jobAgentName: pulumi.decodeOptionalInput(
        map['jobAgentName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
