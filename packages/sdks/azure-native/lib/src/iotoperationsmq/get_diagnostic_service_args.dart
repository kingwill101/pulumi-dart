// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotoperationsmq_get_diagnostic_service_args_doc}
/// Arguments for getDiagnosticService.
/// {@endtemplate}
/// {@macro pulumi_iotoperationsmq_get_diagnostic_service_args_doc}
class const GetDiagnosticServiceArgs({
  /// Name of MQ diagnostic resource
  required final pulumi.Input<String> diagnosticServiceName,

  /// Name of MQ resource
  required final pulumi.Input<String> mqName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diagnosticServiceName': diagnosticServiceName,
      'mqName': mqName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diagnosticServiceName: pulumi.decodeInput(
        map['diagnosticServiceName'],
        pulumi.decodeString,
      ),
      mqName: pulumi.decodeInput(map['mqName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
