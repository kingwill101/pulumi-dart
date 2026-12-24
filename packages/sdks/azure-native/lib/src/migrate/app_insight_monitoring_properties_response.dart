// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_store_details_response.dart';

/// Class for app insight monitoring properties.
class const AppInsightMonitoringPropertiesResponse({
  /// Gets or sets the app insights name.
  final pulumi.Input<String?>? appInsightsName,

  /// Gets or sets a value indicating whether monitoring is enabled.
  final pulumi.Input<bool?>? isEnabled,

  /// Gets or sets the region.
  final pulumi.Input<String?>? region,

  /// Gets or sets the resource group of the resource.
  final pulumi.Input<String?>? resourceGroup,
  final pulumi.Input<SecretStoreDetailsResponse?>? secretStoreDetails,

  /// Gets or sets the subscription id of the resource.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appInsightsName': ?appInsightsName,
      'isEnabled': ?isEnabled,
      'region': ?region,
      'resourceGroup': ?resourceGroup,
      'secretStoreDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SecretStoreDetailsResponse,
            Map<String, dynamic>
          >(secretStoreDetails, (value) => value.toMap()),
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appInsightsName: pulumi.decodeOptionalInput(
        map['appInsightsName'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      secretStoreDetails: pulumi.decodeOptionalObjectInput(
        map['secretStoreDetails'],
        SecretStoreDetailsResponse.fromMap,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
