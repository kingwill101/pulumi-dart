// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datadog_organization_properties_response.dart';
import 'user_info_response.dart';

/// Properties specific to the monitor resource.
class const MonitorPropertiesResponse({
  /// Specify the Datadog organization name. In the case of linking to existing organizations, Id, ApiKey, and Applicationkey is required as well.
  final pulumi.Input<DatadogOrganizationPropertiesResponse?>?
  datadogOrganizationProperties,
  required final pulumi.Input<String> liftrResourceCategory,

  /// The priority of the resource.
  required final pulumi.Input<int> liftrResourcePreference,

  /// Flag specifying the Marketplace Subscription Status of the resource. If payment is not made in time, the resource will go in Suspended state.
  required final pulumi.Input<String> marketplaceSubscriptionStatus,

  /// Flag specifying if the resource monitoring is enabled or disabled.
  final pulumi.Input<String?>? monitoringStatus,
  required final pulumi.Input<String> provisioningState,

  /// Includes name, email and optionally, phone number. User Information can't be null.
  final pulumi.Input<UserInfoResponse?>? userInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datadogOrganizationProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DatadogOrganizationPropertiesResponse,
            Map<String, dynamic>
          >(datadogOrganizationProperties, (value) => value.toMap()),
      'liftrResourceCategory': liftrResourceCategory,
      'liftrResourcePreference': liftrResourcePreference,
      'marketplaceSubscriptionStatus': marketplaceSubscriptionStatus,
      'monitoringStatus': ?monitoringStatus,
      'provisioningState': provisioningState,
      'userInfo':
          ?pulumi.Input.mapOptionalInputValue<
            UserInfoResponse,
            Map<String, dynamic>
          >(userInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datadogOrganizationProperties: pulumi.decodeOptionalObjectInput(
        map['datadogOrganizationProperties'],
        DatadogOrganizationPropertiesResponse.fromMap,
      ),
      liftrResourceCategory: pulumi.decodeInput(
        map['liftrResourceCategory'],
        pulumi.decodeString,
      ),
      liftrResourcePreference: pulumi.decodeInput(
        map['liftrResourcePreference'],
        pulumi.decodeInt,
      ),
      marketplaceSubscriptionStatus: pulumi.decodeInput(
        map['marketplaceSubscriptionStatus'],
        pulumi.decodeString,
      ),
      monitoringStatus: pulumi.decodeOptionalInput(
        map['monitoringStatus'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      userInfo: pulumi.decodeOptionalObjectInput(
        map['userInfo'],
        UserInfoResponse.fromMap,
      ),
    );
  }
}
