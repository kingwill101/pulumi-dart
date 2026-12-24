// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appinsights_get_insights_get_insights_args_doc}
/// Arguments for getInsights.
/// {@endtemplate}
/// {@macro pulumi_appinsights_get_insights_get_insights_args_doc}
class const GetInsightsArgs({
  /// Specifies the name of the Application Insights component.
  required final pulumi.Input<String> name,

  /// Specifies the name of the resource group the Application Insights component is located in.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
