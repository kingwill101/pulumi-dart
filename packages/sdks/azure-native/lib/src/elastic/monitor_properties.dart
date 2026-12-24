// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_details.dart';
import 'user_info.dart';

/// Properties specific to the monitor resource.
class const MonitorProperties({
  /// Flag to determine if User API Key has to be generated and shared.
  final pulumi.Input<bool?>? generateApiKey,

  /// Flag specifying if the resource monitoring is enabled or disabled.
  final pulumi.Input<dynamic>? monitoringStatus,

  /// Plan details of the monitor resource.
  final pulumi.Input<PlanDetails?>? planDetails,

  /// Provisioning state of the monitor resource.
  final pulumi.Input<dynamic>? provisioningState,

  /// Status of Azure Subscription where Marketplace SaaS is located.
  final pulumi.Input<String?>? saaSAzureSubscriptionStatus,

  /// A unique identifier associated with the campaign.
  final pulumi.Input<String?>? sourceCampaignId,

  /// Name of the marketing campaign.
  final pulumi.Input<String?>? sourceCampaignName,

  /// State of the Azure Subscription containing the monitor resource
  final pulumi.Input<String?>? subscriptionState,

  /// User information.
  final pulumi.Input<UserInfo?>? userInfo,

  /// Version of elastic of the monitor resource
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'generateApiKey': ?generateApiKey,
      'monitoringStatus': ?monitoringStatus,
      'planDetails':
          ?pulumi.Input.mapOptionalInputValue<
            PlanDetails,
            Map<String, dynamic>
          >(planDetails, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
      'saaSAzureSubscriptionStatus': ?saaSAzureSubscriptionStatus,
      'sourceCampaignId': ?sourceCampaignId,
      'sourceCampaignName': ?sourceCampaignName,
      'subscriptionState': ?subscriptionState,
      'userInfo':
          ?pulumi.Input.mapOptionalInputValue<UserInfo, Map<String, dynamic>>(
            userInfo,
            (value) => value.toMap(),
          ),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      generateApiKey: pulumi.decodeOptionalInput(
        map['generateApiKey'],
        pulumi.decodeBool,
      ),
      monitoringStatus: pulumi.decodeOptionalInput(
        map['monitoringStatus'],
        (value) => value,
      ),
      planDetails: pulumi.decodeOptionalObjectInput(
        map['planDetails'],
        PlanDetails.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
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
      userInfo: pulumi.decodeOptionalObjectInput(
        map['userInfo'],
        UserInfo.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
