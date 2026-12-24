// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_deployment_stacks_what_if_results_at_subscription_args_doc}
/// Arguments for getDeploymentStacksWhatIfResultsAtSubscription.
/// {@endtemplate}
/// {@macro pulumi_resources_get_deployment_stacks_what_if_results_at_subscription_args_doc}
class const GetDeploymentStacksWhatIfResultsAtSubscriptionArgs({
  /// Name of the deployment stack what-if result.
  required final pulumi.Input<String> deploymentStacksWhatIfResultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentStacksWhatIfResultName': deploymentStacksWhatIfResultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentStacksWhatIfResultName: pulumi.decodeInput(
        map['deploymentStacksWhatIfResultName'],
        pulumi.decodeString,
      ),
    );
  }
}
