// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_maintenance_get_configuration_assignments_for_subscription_args_doc}
/// Arguments for getConfigurationAssignmentsForSubscription.
/// {@endtemplate}
/// {@macro pulumi_maintenance_get_configuration_assignments_for_subscription_args_doc}
class const GetConfigurationAssignmentsForSubscriptionArgs({
  /// The name of the ConfigurationAssignment
  required final pulumi.Input<String> configurationAssignmentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationAssignmentName': configurationAssignmentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationAssignmentName: pulumi.decodeInput(
        map['configurationAssignmentName'],
        pulumi.decodeString,
      ),
    );
  }
}
