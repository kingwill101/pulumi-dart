// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_svc_container_settings_response.dart';
import 'app_svc_native_settings_response.dart';
import 'billing_settings_response.dart';
import 'performance_data_response.dart';
import 'savings_settings_response.dart';

/// Web app assessment settings class.
class const WebAppAssessmentSettingsResponse({
  /// App Service container settings.
  required final pulumi.Input<AppSvcContainerSettingsResponse>
  appSvcContainerSettings,

  /// App Service native settings.
  required final pulumi.Input<AppSvcNativeSettingsResponse>
  appSvcNativeSettings,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final pulumi.Input<String?>? azureLocation,

  /// Azure security offering type.
  required final pulumi.Input<String> azureSecurityOfferingType,

  /// Gets or sets the billing settings.
  final pulumi.Input<BillingSettingsResponse?>? billingSettings,

  /// Currency in which prices should be reported.
  final pulumi.Input<String?>? currency,

  /// Custom discount percentage.
  final pulumi.Input<double?>? discountPercentage,

  /// Gets or sets user configurable setting to display the environment type.
  final pulumi.Input<String?>? environmentType,

  /// Gets or sets the performance data.
  final pulumi.Input<PerformanceDataResponse?>? performanceData,

  /// Gets or sets the savings settings.
  final pulumi.Input<SavingsSettingsResponse?>? savingsSettings,

  /// Percentage of buffer that user wants on performance metrics when recommending
  /// Azure sizes.
  final pulumi.Input<double?>? scalingFactor,

  /// Assessment sizing criterion.
  final pulumi.Input<String?>? sizingCriterion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSvcContainerSettings':
          pulumi.Input.mapInputValue<
            AppSvcContainerSettingsResponse,
            Map<String, dynamic>
          >(appSvcContainerSettings, (value) => value.toMap()),
      'appSvcNativeSettings':
          pulumi.Input.mapInputValue<
            AppSvcNativeSettingsResponse,
            Map<String, dynamic>
          >(appSvcNativeSettings, (value) => value.toMap()),
      'azureLocation': ?azureLocation,
      'azureSecurityOfferingType': azureSecurityOfferingType,
      'billingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BillingSettingsResponse,
            Map<String, dynamic>
          >(billingSettings, (value) => value.toMap()),
      'currency': ?currency,
      'discountPercentage': ?discountPercentage,
      'environmentType': ?environmentType,
      'performanceData':
          ?pulumi.Input.mapOptionalInputValue<
            PerformanceDataResponse,
            Map<String, dynamic>
          >(performanceData, (value) => value.toMap()),
      'savingsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SavingsSettingsResponse,
            Map<String, dynamic>
          >(savingsSettings, (value) => value.toMap()),
      'scalingFactor': ?scalingFactor,
      'sizingCriterion': ?sizingCriterion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appSvcContainerSettings: pulumi.decodeObjectInput(
        map['appSvcContainerSettings'],
        AppSvcContainerSettingsResponse.fromMap,
      ),
      appSvcNativeSettings: pulumi.decodeObjectInput(
        map['appSvcNativeSettings'],
        AppSvcNativeSettingsResponse.fromMap,
      ),
      azureLocation: pulumi.decodeOptionalInput(
        map['azureLocation'],
        pulumi.decodeString,
      ),
      azureSecurityOfferingType: pulumi.decodeInput(
        map['azureSecurityOfferingType'],
        pulumi.decodeString,
      ),
      billingSettings: pulumi.decodeOptionalObjectInput(
        map['billingSettings'],
        BillingSettingsResponse.fromMap,
      ),
      currency: pulumi.decodeOptionalInput(
        map['currency'],
        pulumi.decodeString,
      ),
      discountPercentage: pulumi.decodeOptionalInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      environmentType: pulumi.decodeOptionalInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      performanceData: pulumi.decodeOptionalObjectInput(
        map['performanceData'],
        PerformanceDataResponse.fromMap,
      ),
      savingsSettings: pulumi.decodeOptionalObjectInput(
        map['savingsSettings'],
        SavingsSettingsResponse.fromMap,
      ),
      scalingFactor: pulumi.decodeOptionalInput(
        map['scalingFactor'],
        pulumi.decodeNumber,
      ),
      sizingCriterion: pulumi.decodeOptionalInput(
        map['sizingCriterion'],
        pulumi.decodeString,
      ),
    );
  }
}
