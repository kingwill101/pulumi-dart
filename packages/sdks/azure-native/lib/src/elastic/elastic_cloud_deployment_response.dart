// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the user's elastic deployment associated with the monitor resource.
class const ElasticCloudDeploymentResponse({
  /// Associated Azure subscription Id for the elastic deployment.
  required final pulumi.Input<String> azureSubscriptionId,

  /// Elastic deployment Id
  required final pulumi.Input<String> deploymentId,

  /// Region where Deployment at Elastic side took place.
  required final pulumi.Input<String> elasticsearchRegion,

  /// Elasticsearch ingestion endpoint of the Elastic deployment.
  required final pulumi.Input<String> elasticsearchServiceUrl,

  /// Kibana endpoint of the Elastic deployment.
  required final pulumi.Input<String> kibanaServiceUrl,

  /// Kibana dashboard sso URL of the Elastic deployment.
  required final pulumi.Input<String> kibanaSsoUrl,

  /// Elastic deployment name
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureSubscriptionId': azureSubscriptionId,
      'deploymentId': deploymentId,
      'elasticsearchRegion': elasticsearchRegion,
      'elasticsearchServiceUrl': elasticsearchServiceUrl,
      'kibanaServiceUrl': kibanaServiceUrl,
      'kibanaSsoUrl': kibanaSsoUrl,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureSubscriptionId: pulumi.decodeInput(
        map['azureSubscriptionId'],
        pulumi.decodeString,
      ),
      deploymentId: pulumi.decodeInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      elasticsearchRegion: pulumi.decodeInput(
        map['elasticsearchRegion'],
        pulumi.decodeString,
      ),
      elasticsearchServiceUrl: pulumi.decodeInput(
        map['elasticsearchServiceUrl'],
        pulumi.decodeString,
      ),
      kibanaServiceUrl: pulumi.decodeInput(
        map['kibanaServiceUrl'],
        pulumi.decodeString,
      ),
      kibanaSsoUrl: pulumi.decodeInput(
        map['kibanaSsoUrl'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
