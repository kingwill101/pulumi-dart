// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_svc_container_settings.dart';
import 'app_svc_native_settings.dart';
import 'billing_settings.dart';
import 'performance_data.dart';
import 'savings_settings.dart';

/// Web app assessment settings class.
class const WebAppAssessmentSettings({
  /// App Service container settings.
  required final pulumi.Input<AppSvcContainerSettings> appSvcContainerSettings,

  /// App Service native settings.
  required final pulumi.Input<AppSvcNativeSettings> appSvcNativeSettings,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final pulumi.Input<String?>? azureLocation,

  /// Azure security offering type.
  required final pulumi.Input<dynamic> azureSecurityOfferingType,

  /// Gets or sets the billing settings.
  final pulumi.Input<BillingSettings?>? billingSettings,

  /// Currency in which prices should be reported.
  final pulumi.Input<dynamic>? currency,

  /// Custom discount percentage.
  final pulumi.Input<double?>? discountPercentage,

  /// Gets or sets user configurable setting to display the environment type.
  final pulumi.Input<dynamic>? environmentType,

  /// Gets or sets the performance data.
  final pulumi.Input<PerformanceData?>? performanceData,

  /// Gets or sets the savings settings.
  final pulumi.Input<SavingsSettings?>? savingsSettings,

  /// Percentage of buffer that user wants on performance metrics when recommending
  /// Azure sizes.
  final pulumi.Input<double?>? scalingFactor,

  /// Assessment sizing criterion.
  final pulumi.Input<dynamic>? sizingCriterion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSvcContainerSettings':
          pulumi.Input.mapInputValue<
            AppSvcContainerSettings,
            Map<String, dynamic>
          >(appSvcContainerSettings, (value) => value.toMap()),
      'appSvcNativeSettings':
          pulumi.Input.mapInputValue<
            AppSvcNativeSettings,
            Map<String, dynamic>
          >(appSvcNativeSettings, (value) => value.toMap()),
      'azureLocation': ?azureLocation,
      'azureSecurityOfferingType': azureSecurityOfferingType,
      'billingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BillingSettings,
            Map<String, dynamic>
          >(billingSettings, (value) => value.toMap()),
      'currency': ?currency,
      'discountPercentage': ?discountPercentage,
      'environmentType': ?environmentType,
      'performanceData':
          ?pulumi.Input.mapOptionalInputValue<
            PerformanceData,
            Map<String, dynamic>
          >(performanceData, (value) => value.toMap()),
      'savingsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SavingsSettings,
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
        AppSvcContainerSettings.fromMap,
      ),
      appSvcNativeSettings: pulumi.decodeObjectInput(
        map['appSvcNativeSettings'],
        AppSvcNativeSettings.fromMap,
      ),
      azureLocation: pulumi.decodeOptionalInput(
        map['azureLocation'],
        pulumi.decodeString,
      ),
      azureSecurityOfferingType: pulumi.decodeInput(
        map['azureSecurityOfferingType'],
        (value) => value,
      ),
      billingSettings: pulumi.decodeOptionalObjectInput(
        map['billingSettings'],
        BillingSettings.fromMap,
      ),
      currency: pulumi.decodeOptionalInput(map['currency'], (value) => value),
      discountPercentage: pulumi.decodeOptionalInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      environmentType: pulumi.decodeOptionalInput(
        map['environmentType'],
        (value) => value,
      ),
      performanceData: pulumi.decodeOptionalObjectInput(
        map['performanceData'],
        PerformanceData.fromMap,
      ),
      savingsSettings: pulumi.decodeOptionalObjectInput(
        map['savingsSettings'],
        SavingsSettings.fromMap,
      ),
      scalingFactor: pulumi.decodeOptionalInput(
        map['scalingFactor'],
        pulumi.decodeNumber,
      ),
      sizingCriterion: pulumi.decodeOptionalInput(
        map['sizingCriterion'],
        (value) => value,
      ),
    );
  }
}
