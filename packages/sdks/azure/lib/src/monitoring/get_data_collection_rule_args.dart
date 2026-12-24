// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitoring_get_data_collection_rule_get_data_collection_rule_args_doc}
/// Arguments for getDataCollectionRule.
/// {@endtemplate}
/// {@macro pulumi_monitoring_get_data_collection_rule_get_data_collection_rule_args_doc}
class const GetDataCollectionRuleArgs({
  /// Specifies the name of the Data Collection Rule.
  required final pulumi.Input<String> name,

  /// Specifies the name of the resource group the Data Collection Rule is located in.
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
