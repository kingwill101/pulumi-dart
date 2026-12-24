// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_core_get_subscription_template_deployment_get_subscription_template_deployment_args_doc}
/// Arguments for getSubscriptionTemplateDeployment.
/// {@endtemplate}
/// {@macro pulumi_core_get_subscription_template_deployment_get_subscription_template_deployment_args_doc}
class const GetSubscriptionTemplateDeploymentArgs({
  /// The name of this Subscription Template Deployment.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
