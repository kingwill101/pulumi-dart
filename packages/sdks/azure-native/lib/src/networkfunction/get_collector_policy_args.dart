// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkfunction_get_collector_policy_args_doc}
/// Arguments for getCollectorPolicy.
/// {@endtemplate}
/// {@macro pulumi_networkfunction_get_collector_policy_args_doc}
class const GetCollectorPolicyArgs({
  /// Azure Traffic Collector name
  required final pulumi.Input<String> azureTrafficCollectorName,

  /// Collector Policy Name
  required final pulumi.Input<String> collectorPolicyName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureTrafficCollectorName': azureTrafficCollectorName,
      'collectorPolicyName': collectorPolicyName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureTrafficCollectorName: pulumi.decodeInput(
        map['azureTrafficCollectorName'],
        pulumi.decodeString,
      ),
      collectorPolicyName: pulumi.decodeInput(
        map['collectorPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
