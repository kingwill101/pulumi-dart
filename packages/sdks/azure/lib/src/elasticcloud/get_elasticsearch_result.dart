// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_elasticsearch_log.dart';

/// Result data returned by getElasticsearch.
class const GetElasticsearchResult({
  /// The ID of the Deployment within Elastic Cloud.
  final String? elasticCloudDeploymentId,

  /// The Email Address which is associated with this Elasticsearch account.
  final String? elasticCloudEmailAddress,

  /// The Default URL used for Single Sign On (SSO) to Elastic Cloud.
  final String? elasticCloudSsoDefaultUrl,

  /// The ID of the User Account within Elastic Cloud.
  final String? elasticCloudUserId,

  /// The URL to the Elasticsearch Service associated with this Elasticsearch.
  final String? elasticsearchServiceUrl,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The URL to the Kibana Dashboard associated with this Elasticsearch.
  final String? kibanaServiceUrl,

  /// The URI used for SSO to the Kibana Dashboard associated with this Elasticsearch.
  final String? kibanaSsoUri,

  /// The Azure Region in which this Elasticsearch exists.
  final String? location,

  /// A `logs` block as defined below.
  final List<GetElasticsearchLog>? logs,

  /// Specifies if monitoring is enabled on this Elasticsearch or not.
  final bool? monitoringEnabled,

  /// The name (key) of the Tag which should be filtered.
  final String? name,
  final String? resourceGroupName,

  /// The name of the SKU used for this Elasticsearch.
  final String? skuName,

  /// A mapping of tags assigned to the Elasticsearch.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticCloudDeploymentId': ?elasticCloudDeploymentId,
      'elasticCloudEmailAddress': ?elasticCloudEmailAddress,
      'elasticCloudSsoDefaultUrl': ?elasticCloudSsoDefaultUrl,
      'elasticCloudUserId': ?elasticCloudUserId,
      'elasticsearchServiceUrl': ?elasticsearchServiceUrl,
      'id': ?id,
      'kibanaServiceUrl': ?kibanaServiceUrl,
      'kibanaSsoUri': ?kibanaSsoUri,
      'location': ?location,
      'logs': ?switch (logs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetElasticsearchLog, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'monitoringEnabled': ?monitoringEnabled,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticCloudDeploymentId: pulumi.decodeOptional(
        map['elasticCloudDeploymentId'],
        pulumi.decodeString,
      ),
      elasticCloudEmailAddress: pulumi.decodeOptional(
        map['elasticCloudEmailAddress'],
        pulumi.decodeString,
      ),
      elasticCloudSsoDefaultUrl: pulumi.decodeOptional(
        map['elasticCloudSsoDefaultUrl'],
        pulumi.decodeString,
      ),
      elasticCloudUserId: pulumi.decodeOptional(
        map['elasticCloudUserId'],
        pulumi.decodeString,
      ),
      elasticsearchServiceUrl: pulumi.decodeOptional(
        map['elasticsearchServiceUrl'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kibanaServiceUrl: pulumi.decodeOptional(
        map['kibanaServiceUrl'],
        pulumi.decodeString,
      ),
      kibanaSsoUri: pulumi.decodeOptional(
        map['kibanaSsoUri'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logs: pulumi.decodeOptional(
        map['logs'],
        (value) => pulumi.decodeObjectList(value, GetElasticsearchLog.fromMap),
      ),
      monitoringEnabled: pulumi.decodeOptional(
        map['monitoringEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
