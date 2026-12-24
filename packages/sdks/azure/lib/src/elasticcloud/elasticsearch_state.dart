// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elasticsearch_logs.dart';

/// Input properties used for looking up and filtering Elasticsearch resources.
class const ElasticsearchState({
  /// The ID of the Deployment within Elastic Cloud.
  final pulumi.Input<String?>? elasticCloudDeploymentId,

  /// Specifies the Email Address which should be associated with this Elasticsearch account. Changing this forces a new Elasticsearch to be created.
  final pulumi.Input<String?>? elasticCloudEmailAddress,

  /// The Default URL used for Single Sign On (SSO) to Elastic Cloud.
  final pulumi.Input<String?>? elasticCloudSsoDefaultUrl,

  /// The ID of the User Account within Elastic Cloud.
  final pulumi.Input<String?>? elasticCloudUserId,

  /// The URL to the Elasticsearch Service associated with this Elasticsearch.
  final pulumi.Input<String?>? elasticsearchServiceUrl,

  /// The URL to the Kibana Dashboard associated with this Elasticsearch.
  final pulumi.Input<String?>? kibanaServiceUrl,

  /// The URI used for SSO to the Kibana Dashboard associated with this Elasticsearch.
  final pulumi.Input<String?>? kibanaSsoUri,

  /// The Azure Region where the Elasticsearch resource should exist. Changing this forces a new Elasticsearch to be created.
  final pulumi.Input<String?>? location,

  /// A `logs` block as defined below.
  final pulumi.Input<ElasticsearchLogs?>? logs,

  /// Specifies if the Elasticsearch should have monitoring configured? Defaults to `true`. Changing this forces a new Elasticsearch to be created.
  final pulumi.Input<bool?>? monitoringEnabled,

  /// The name which should be used for this Elasticsearch resource. Changing this forces a new Elasticsearch to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Elasticsearch resource should exist. Changing this forces a new Elasticsearch to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Specifies the name of the SKU for this Elasticsearch. Changing this forces a new Elasticsearch to be created.
  ///
  /// &gt; **Note:** The SKU depends on the Elasticsearch Plans available for your account and is a combination of PlanID_Term.
  /// Ex: If the plan ID is "planXYZ" and term is "Yearly", the SKU will be "planXYZ_Yearly".
  /// You may find your eligible plans [here](https://portal.azure.com/#view/Microsoft_Azure_Marketplace/GalleryItemDetailsBladeNopdl/id/elastic.ec-azure-pp) or in the online documentation [here](https://azuremarketplace.microsoft.com/en-us/marketplace/apps/elastic.ec-azure-pp?tab=PlansAndPrice) for more details or in case of any issues with the SKU.
  final pulumi.Input<String?>? skuName,

  /// A mapping of tags which should be assigned to the Elasticsearch resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticCloudDeploymentId': ?elasticCloudDeploymentId,
      'elasticCloudEmailAddress': ?elasticCloudEmailAddress,
      'elasticCloudSsoDefaultUrl': ?elasticCloudSsoDefaultUrl,
      'elasticCloudUserId': ?elasticCloudUserId,
      'elasticsearchServiceUrl': ?elasticsearchServiceUrl,
      'kibanaServiceUrl': ?kibanaServiceUrl,
      'kibanaSsoUri': ?kibanaSsoUri,
      'location': ?location,
      'logs':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticsearchLogs,
            Map<String, dynamic>
          >(logs, (value) => value.toMap()),
      'monitoringEnabled': ?monitoringEnabled,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticCloudDeploymentId: pulumi.decodeOptionalInput(
        map['elasticCloudDeploymentId'],
        pulumi.decodeString,
      ),
      elasticCloudEmailAddress: pulumi.decodeOptionalInput(
        map['elasticCloudEmailAddress'],
        pulumi.decodeString,
      ),
      elasticCloudSsoDefaultUrl: pulumi.decodeOptionalInput(
        map['elasticCloudSsoDefaultUrl'],
        pulumi.decodeString,
      ),
      elasticCloudUserId: pulumi.decodeOptionalInput(
        map['elasticCloudUserId'],
        pulumi.decodeString,
      ),
      elasticsearchServiceUrl: pulumi.decodeOptionalInput(
        map['elasticsearchServiceUrl'],
        pulumi.decodeString,
      ),
      kibanaServiceUrl: pulumi.decodeOptionalInput(
        map['kibanaServiceUrl'],
        pulumi.decodeString,
      ),
      kibanaSsoUri: pulumi.decodeOptionalInput(
        map['kibanaSsoUri'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logs: pulumi.decodeOptionalObjectInput(
        map['logs'],
        ElasticsearchLogs.fromMap,
      ),
      monitoringEnabled: pulumi.decodeOptionalInput(
        map['monitoringEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
