// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'billing_settings.dart';
import 'performance_data.dart';
import 'savings_settings.dart';

/// Properties of the AVS assessment.
class const AvsAssessmentSettings({
  /// AVS Assessment Scenario.
  final pulumi.Input<dynamic>? avsAssessmentScenario,

  /// Azure Location or Azure region where to which the machines will be migrated.
  final pulumi.Input<String?>? azureLocation,

  /// Gets or sets the billing settings.
  final pulumi.Input<BillingSettings?>? billingSettings,

  /// Gets or sets the CPU headroom.
  final pulumi.Input<double?>? cpuHeadroom,

  /// Currency in which prices should be reported.
  final pulumi.Input<dynamic>? currency,

  /// De-duplication compression.
  final pulumi.Input<double?>? dedupeCompression,

  /// Custom discount percentage.
  final pulumi.Input<double?>? discountPercentage,

  /// Gets or sets user configurable setting to display the environment type.
  final pulumi.Input<dynamic>? environmentType,

  /// List of AVS external storage types.
  final pulumi.Input<List<dynamic>?>? externalStorageTypes,

  /// List of Failures to tolerate and RAID levels in a common property.
  final pulumi.Input<List<dynamic>?>? failuresToTolerateAndRaidLevelList,

  /// Is Stretch Cluster Enabled.
  final pulumi.Input<bool?>? isStretchClusterEnabled,

  /// Is VCF license applied
  final pulumi.Input<bool?>? isVcfByolEnabled,

  /// Memory overcommit.
  final pulumi.Input<double?>? memOvercommit,

  /// AVS node types.
  final pulumi.Input<List<dynamic>?>? nodeTypes,

  /// Gets or sets the performance data.
  final pulumi.Input<PerformanceData?>? performanceData,

  /// Gets or sets the savings settings.
  final pulumi.Input<SavingsSettings?>? savingsSettings,

  /// Percentage of buffer that user wants on performance metrics when recommending
  /// Azure sizes.
  final pulumi.Input<double?>? scalingFactor,

  /// Assessment sizing criterion.
  final pulumi.Input<dynamic>? sizingCriterion,

  /// VCPU over subscription.
  final pulumi.Input<double?>? vcpuOversubscription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'avsAssessmentScenario': ?avsAssessmentScenario,
      'azureLocation': ?azureLocation,
      'billingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BillingSettings,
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
      'vcpuOversubscription': ?vcpuOversubscription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avsAssessmentScenario: pulumi.decodeOptionalInput(
        map['avsAssessmentScenario'],
        (value) => value,
      ),
      azureLocation: pulumi.decodeOptionalInput(
        map['azureLocation'],
        pulumi.decodeString,
      ),
      billingSettings: pulumi.decodeOptionalObjectInput(
        map['billingSettings'],
        BillingSettings.fromMap,
      ),
      cpuHeadroom: pulumi.decodeOptionalInput(
        map['cpuHeadroom'],
        pulumi.decodeNumber,
      ),
      currency: pulumi.decodeOptionalInput(map['currency'], (value) => value),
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
        (value) => value,
      ),
      externalStorageTypes: pulumi.decodeOptionalInput(
        map['externalStorageTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      failuresToTolerateAndRaidLevelList: pulumi.decodeOptionalInput(
        map['failuresToTolerateAndRaidLevelList'],
        (value) => pulumi.decodeList(value, (value) => value),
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
        (value) => pulumi.decodeList(value, (value) => value),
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
      vcpuOversubscription: pulumi.decodeOptionalInput(
        map['vcpuOversubscription'],
        pulumi.decodeNumber,
      ),
    );
  }
}
