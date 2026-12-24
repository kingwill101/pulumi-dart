// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_insights_component_data_volume_cap.dart';

/// {@template pulumi_applicationinsights_component_current_billing_feature_args_doc}
/// The set of arguments for ComponentCurrentBillingFeature.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_component_current_billing_feature_args_doc}
class const ComponentCurrentBillingFeatureArgs({
  /// Current enabled pricing plan. When the component is in the Enterprise plan, this will list both 'Basic' and 'Application Insights Enterprise'.
  final pulumi.Input<List<String>?>? currentBillingFeatures,

  /// An Application Insights component daily data volume cap
  final pulumi.Input<ApplicationInsightsComponentDataVolumeCap?>? dataVolumeCap,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Application Insights component resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentBillingFeatures': ?currentBillingFeatures,
      'dataVolumeCap':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationInsightsComponentDataVolumeCap,
            Map<String, dynamic>
          >(dataVolumeCap, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentBillingFeatures: pulumi.decodeOptionalInput(
        map['currentBillingFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataVolumeCap: pulumi.decodeOptionalObjectInput(
        map['dataVolumeCap'],
        ApplicationInsightsComponentDataVolumeCap.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
