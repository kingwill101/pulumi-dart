// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'marketplace_saa_sinfo_response.dart';

/// Result data returned by listDeploymentInfo.
class const ListDeploymentInfoResult({
  /// Deployment URL of the elasticsearch in Elastic cloud deployment.
  final String? deploymentUrl,

  /// Disk capacity of the elasticsearch in Elastic cloud deployment.
  final String? diskCapacity,

  /// Elasticsearch endpoint in Elastic cloud deployment. This is either the aliased_endpoint if available, or the service_url otherwise.
  final String? elasticsearchEndPoint,

  /// Marketplace SaaS Info of the resource.
  final MarketplaceSaaSInfoResponse? marketplaceSaasInfo,

  /// RAM capacity of the elasticsearch in Elastic cloud deployment.
  final String? memoryCapacity,

  /// The Elastic deployment status.
  final String? status,

  /// Version of the elasticsearch in Elastic cloud deployment.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentUrl': ?deploymentUrl,
      'diskCapacity': ?diskCapacity,
      'elasticsearchEndPoint': ?elasticsearchEndPoint,
      'marketplaceSaasInfo': ?marketplaceSaasInfo?.toMap(),
      'memoryCapacity': ?memoryCapacity,
      'status': ?status,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentUrl: pulumi.decodeOptional(
        map['deploymentUrl'],
        pulumi.decodeString,
      ),
      diskCapacity: pulumi.decodeOptional(
        map['diskCapacity'],
        pulumi.decodeString,
      ),
      elasticsearchEndPoint: pulumi.decodeOptional(
        map['elasticsearchEndPoint'],
        pulumi.decodeString,
      ),
      marketplaceSaasInfo: pulumi.decodeNullableObject(
        map['marketplaceSaasInfo'],
        MarketplaceSaaSInfoResponse.fromMap,
      ),
      memoryCapacity: pulumi.decodeOptional(
        map['memoryCapacity'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
