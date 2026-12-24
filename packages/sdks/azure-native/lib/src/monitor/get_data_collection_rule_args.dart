// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_get_data_collection_rule_args_doc}
/// Arguments for getDataCollectionRule.
/// {@endtemplate}
/// {@macro pulumi_monitor_get_data_collection_rule_args_doc}
class const GetDataCollectionRuleArgs({
  /// The name of the data collection rule. The name is case insensitive.
  required final pulumi.Input<String> dataCollectionRuleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCollectionRuleName': dataCollectionRuleName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCollectionRuleName: pulumi.decodeInput(
        map['dataCollectionRuleName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
