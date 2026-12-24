// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_agent_identity_response.dart';
import 'sku_response.dart';

/// Result data returned by getJobAgent.
class const GetJobAgentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource ID of the database to store job metadata in.
  final String? databaseId,

  /// Resource ID.
  final String? id,

  /// The identity of the job agent.
  final JobAgentIdentityResponse? identity,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The name and tier of the SKU.
  final SkuResponse? sku,

  /// The state of the job agent.
  final String? state,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'databaseId': ?databaseId,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'sku': ?sku?.toMap(),
      'state': ?state,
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
      databaseId: pulumi.decodeOptional(map['databaseId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        JobAgentIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
