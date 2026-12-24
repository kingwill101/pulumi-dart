// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_organization_to_azure_subscription_mapping_response_properties_response.dart';

/// Result data returned by getOrganizationElasticToAzureSubscriptionMapping.
class const GetOrganizationElasticToAzureSubscriptionMappingResult({
  /// The properties of Azure Subscription ID to which the Organization of the logged in user belongs and gets billed into.
  final ElasticOrganizationToAzureSubscriptionMappingResponsePropertiesResponse?
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'properties': ?properties?.toMap()};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeNullableObject(
        map['properties'],
        ElasticOrganizationToAzureSubscriptionMappingResponsePropertiesResponse
            .fromMap,
      ),
    );
  }
}
