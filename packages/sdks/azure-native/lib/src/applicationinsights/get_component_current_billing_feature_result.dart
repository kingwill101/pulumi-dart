// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_insights_component_data_volume_cap_response.dart';

/// Result data returned by getComponentCurrentBillingFeature.
class const GetComponentCurrentBillingFeatureResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Current enabled pricing plan. When the component is in the Enterprise plan, this will list both 'Basic' and 'Application Insights Enterprise'.
  final List<String>? currentBillingFeatures,

  /// An Application Insights component daily data volume cap
  final ApplicationInsightsComponentDataVolumeCapResponse? dataVolumeCap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'currentBillingFeatures': ?currentBillingFeatures,
      'dataVolumeCap': ?dataVolumeCap?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      currentBillingFeatures: pulumi.decodeOptional(
        map['currentBillingFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataVolumeCap: pulumi.decodeNullableObject(
        map['dataVolumeCap'],
        ApplicationInsightsComponentDataVolumeCapResponse.fromMap,
      ),
    );
  }
}
