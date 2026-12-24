// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_repricing_config_response.dart';

/// Result data returned by getCustomerRepricingConfig.
class const GetCustomerRepricingConfigResult({
  /// Resource name of the CustomerRepricingConfig. Format: accounts/{account_id}/customers/{customer_id}/customerRepricingConfigs/{id}.
  final String? name,

  /// The configuration for bill modifications made by a reseller before sending it to customers.
  final GoogleCloudChannelV1RepricingConfigResponse? repricingConfig,

  /// Timestamp of an update to the repricing rule. If `update_time` is after RepricingConfig.effective_invoice_month then it indicates this was set mid-month.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'repricingConfig': ?repricingConfig?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      repricingConfig: pulumi.decodeNullableObject(
        map['repricingConfig'],
        GoogleCloudChannelV1RepricingConfigResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
