// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_properties_response.dart';
import 'plan_details_response.dart';

/// Properties specific to the monitor resource.
class const MonitorPropertiesResponse({
  /// Elastic cloud properties.
  final pulumi.Input<ElasticPropertiesResponse?>? elasticProperties,

  /// Flag to determine if User API Key has to be generated and shared.
  final pulumi.Input<bool?>? generateApiKey,
  required final pulumi.Input<String> liftrResourceCategory,

  /// The priority of the resource.
  required final pulumi.Input<int> liftrResourcePreference,

  /// Flag specifying if the resource monitoring is enabled or disabled.
  final pulumi.Input<String?>? monitoringStatus,

  /// Plan details of the monitor resource.
  final pulumi.Input<PlanDetailsResponse?>? planDetails,

  /// Provisioning state of the monitor resource.
  final pulumi.Input<String?>? provisioningState,

  /// Status of Azure Subscription where Marketplace SaaS is located.
  final pulumi.Input<String?>? saaSAzureSubscriptionStatus,

  /// A unique identifier associated with the campaign.
  final pulumi.Input<String?>? sourceCampaignId,

  /// Name of the marketing campaign.
  final pulumi.Input<String?>? sourceCampaignName,

  /// State of the Azure Subscription containing the monitor resource
  final pulumi.Input<String?>? subscriptionState,

  /// Version of elastic of the monitor resource
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticPropertiesResponse,
            Map<String, dynamic>
          >(elasticProperties, (value) => value.toMap()),
      'generateApiKey': ?generateApiKey,
      'liftrResourceCategory': liftrResourceCategory,
      'liftrResourcePreference': liftrResourcePreference,
      'monitoringStatus': ?monitoringStatus,
      'planDetails':
          ?pulumi.Input.mapOptionalInputValue<
            PlanDetailsResponse,
            Map<String, dynamic>
          >(planDetails, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
      'saaSAzureSubscriptionStatus': ?saaSAzureSubscriptionStatus,
      'sourceCampaignId': ?sourceCampaignId,
      'sourceCampaignName': ?sourceCampaignName,
      'subscriptionState': ?subscriptionState,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticProperties: pulumi.decodeOptionalObjectInput(
        map['elasticProperties'],
        ElasticPropertiesResponse.fromMap,
      ),
      generateApiKey: pulumi.decodeOptionalInput(
        map['generateApiKey'],
        pulumi.decodeBool,
      ),
      liftrResourceCategory: pulumi.decodeInput(
        map['liftrResourceCategory'],
        pulumi.decodeString,
      ),
      liftrResourcePreference: pulumi.decodeInput(
        map['liftrResourcePreference'],
        pulumi.decodeInt,
      ),
      monitoringStatus: pulumi.decodeOptionalInput(
        map['monitoringStatus'],
        pulumi.decodeString,
      ),
      planDetails: pulumi.decodeOptionalObjectInput(
        map['planDetails'],
        PlanDetailsResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      saaSAzureSubscriptionStatus: pulumi.decodeOptionalInput(
        map['saaSAzureSubscriptionStatus'],
        pulumi.decodeString,
      ),
      sourceCampaignId: pulumi.decodeOptionalInput(
        map['sourceCampaignId'],
        pulumi.decodeString,
      ),
      sourceCampaignName: pulumi.decodeOptionalInput(
        map['sourceCampaignName'],
        pulumi.decodeString,
      ),
      subscriptionState: pulumi.decodeOptionalInput(
        map['subscriptionState'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
