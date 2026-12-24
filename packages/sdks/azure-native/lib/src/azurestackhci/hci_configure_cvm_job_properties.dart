// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the customer's intent for updating confidential VM properties
class HciConfigureCvmJobProperties {
  /// Defines the customer's intent for updating confidential VM properties
  final pulumi.Input<dynamic> confidentialVmIntent;

  /// Deployment mode to trigger job.
  final pulumi.Input<dynamic>? deploymentMode;

  /// ClusterJob Type supported.
  /// Expected value is 'ConfigureCVM'.
  final pulumi.Input<String> jobType;

  /// Creates a new [HciConfigureCvmJobProperties].
  /// [confidentialVmIntent] Defines the customer's intent for updating confidential VM properties
  /// [deploymentMode] Deployment mode to trigger job.
  /// [jobType] ClusterJob Type supported.
  new({
    required this.confidentialVmIntent,
    pulumi.Input<dynamic>? deploymentMode,
    required this.jobType,
  }) : deploymentMode = deploymentMode ?? pulumi.Input.fromValue('Deploy');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidentialVmIntent': confidentialVmIntent,
      'deploymentMode': ?deploymentMode,
      'jobType': jobType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidentialVmIntent: pulumi.decodeInput(
        map['confidentialVmIntent'],
        (value) => value,
      ),
      deploymentMode: pulumi.decodeOptionalInput(
        map['deploymentMode'],
        (value) => value,
      ),
      jobType: pulumi.decodeInput(map['jobType'], pulumi.decodeString),
    );
  }
}
