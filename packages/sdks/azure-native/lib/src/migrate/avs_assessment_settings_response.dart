// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'billing_settings_response.dart';
import 'performance_data_response.dart';
import 'savings_settings_response.dart';

/// Properties of the AVS assessment.
class const AvsAssessmentSettingsResponse({
  /// AVS Assessment Scenario.
  final pulumi.Input<String?>? avsAssessmentScenario,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final pulumi.Input<String?>? azureLocation,

  /// Gets or sets the billing settings.
  final pulumi.Input<BillingSettingsResponse?>? billingSettings,

  /// Gets or sets the CPU headroom.
  final pulumi.Input<double?>? cpuHeadroom,

  /// Currency in which prices should be reported.
  final pulumi.Input<String?>? currency,

  /// De-duplication compression.
  final pulumi.Input<double?>? dedupeCompression,

  /// Custom discount percentage.
  final pulumi.Input<double?>? discountPercentage,

  /// Gets or sets user configurable setting to display the environment type.
  final pulumi.Input<String?>? environmentType,

  /// List of AVS external storage types.
  final pulumi.Input<List<String>?>? externalStorageTypes,

  /// List of Failures to tolerate and RAID levels in a common property.
  final pulumi.Input<List<String>?>? failuresToTolerateAndRaidLevelList,

  /// Is Stretch Cluster Enabled.
  final pulumi.Input<bool?>? isStretchClusterEnabled,

  /// Is VCF license applied
  final pulumi.Input<bool?>? isVcfByolEnabled,

  /// Memory overcommit.
  final pulumi.Input<double?>? memOvercommit,

  /// AVS node types.
  final pulumi.Input<List<String>?>? nodeTypes,

  /// Gets or sets the performance data.
  final pulumi.Input<PerformanceDataResponse?>? performanceData,

  /// Gets or sets the savings settings.
  final pulumi.Input<SavingsSettingsResponse?>? savingsSettings,

  /// Percentage of buffer that user wants on performance metrics when recommending
  /// Azure sizes.
  final pulumi.Input<double?>? scalingFactor,

  /// Assessment sizing criterion.
  final pulumi.Input<String?>? sizingCriterion,

  /// VCPU over subscription.
  final pulumi.Input<double?>? vcpuOversubscription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avsAssessmentScenario': ?avsAssessmentScenario,
      'azureLocation': ?azureLocation,
      'billingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BillingSettingsResponse,
            Map<String, dynamic>
          >(billingSettings, (value) => value.toMap()),
      'cpuHeadroom': ?cpuHeadroom,
      'currency': ?currency,
      'dedupeCompression': ?dedupeCompression,
      'discountPercentage': ?discountPercentage,
      'environmentType': ?environmentType,
      'externalStorageTypes': ?externalStorageTypes,
      'failuresToTolerateAndRaidLevelList': ?failuresToTolerateAndRaidLevelList,
      'isStretchClusterEnabled': ?isStretchClusterEnabled,
      'isVcfByolEnabled': ?isVcfByolEnabled,
      'memOvercommit': ?memOvercommit,
      'nodeTypes': ?nodeTypes,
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
      'vcpuOversubscription': ?vcpuOversubscription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avsAssessmentScenario: pulumi.decodeOptionalInput(
        map['avsAssessmentScenario'],
        pulumi.decodeString,
      ),
      azureLocation: pulumi.decodeOptionalInput(
        map['azureLocation'],
        pulumi.decodeString,
      ),
      billingSettings: pulumi.decodeOptionalObjectInput(
        map['billingSettings'],
        BillingSettingsResponse.fromMap,
      ),
      cpuHeadroom: pulumi.decodeOptionalInput(
        map['cpuHeadroom'],
        pulumi.decodeNumber,
      ),
      currency: pulumi.decodeOptionalInput(
        map['currency'],
        pulumi.decodeString,
      ),
      dedupeCompression: pulumi.decodeOptionalInput(
        map['dedupeCompression'],
        pulumi.decodeNumber,
      ),
      discountPercentage: pulumi.decodeOptionalInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      environmentType: pulumi.decodeOptionalInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      externalStorageTypes: pulumi.decodeOptionalInput(
        map['externalStorageTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      failuresToTolerateAndRaidLevelList: pulumi.decodeOptionalInput(
        map['failuresToTolerateAndRaidLevelList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isStretchClusterEnabled: pulumi.decodeOptionalInput(
        map['isStretchClusterEnabled'],
        pulumi.decodeBool,
      ),
      isVcfByolEnabled: pulumi.decodeOptionalInput(
        map['isVcfByolEnabled'],
        pulumi.decodeBool,
      ),
      memOvercommit: pulumi.decodeOptionalInput(
        map['memOvercommit'],
        pulumi.decodeNumber,
      ),
      nodeTypes: pulumi.decodeOptionalInput(
        map['nodeTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      vcpuOversubscription: pulumi.decodeOptionalInput(
        map['vcpuOversubscription'],
        pulumi.decodeNumber,
      ),
    );
  }
}
