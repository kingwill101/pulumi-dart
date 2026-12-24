// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'marketplace_saa_sinfo_response.dart';

/// The properties of Azure Subscription ID to which the Organization of the logged in user belongs and gets billed into.
class const ElasticOrganizationToAzureSubscriptionMappingResponsePropertiesResponse({
  /// The Azure Subscription ID to which the Organization belongs and gets billed into. This is empty for a new user OR a user without an Elastic Organization.
  final pulumi.Input<String?>? billedAzureSubscriptionId,

  /// The Elastic Organization Id.
  final pulumi.Input<String?>? elasticOrganizationId,

  /// The Elastic Organization Name.
  final pulumi.Input<String?>? elasticOrganizationName,

  /// Marketplace SaaS Info of the resource.
  required final pulumi.Input<MarketplaceSaaSInfoResponse> marketplaceSaasInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billedAzureSubscriptionId': ?billedAzureSubscriptionId,
      'elasticOrganizationId': ?elasticOrganizationId,
      'elasticOrganizationName': ?elasticOrganizationName,
      'marketplaceSaasInfo':
          pulumi.Input.mapInputValue<
            MarketplaceSaaSInfoResponse,
            Map<String, dynamic>
          >(marketplaceSaasInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billedAzureSubscriptionId: pulumi.decodeOptionalInput(
        map['billedAzureSubscriptionId'],
        pulumi.decodeString,
      ),
      elasticOrganizationId: pulumi.decodeOptionalInput(
        map['elasticOrganizationId'],
        pulumi.decodeString,
      ),
      elasticOrganizationName: pulumi.decodeOptionalInput(
        map['elasticOrganizationName'],
        pulumi.decodeString,
      ),
      marketplaceSaasInfo: pulumi.decodeObjectInput(
        map['marketplaceSaasInfo'],
        MarketplaceSaaSInfoResponse.fromMap,
      ),
    );
  }
}
