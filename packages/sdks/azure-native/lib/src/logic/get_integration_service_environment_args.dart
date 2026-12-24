// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_get_integration_service_environment_args_doc}
/// Arguments for getIntegrationServiceEnvironment.
/// {@endtemplate}
/// {@macro pulumi_logic_get_integration_service_environment_args_doc}
class const GetIntegrationServiceEnvironmentArgs({
  /// The integration service environment name.
  required final pulumi.Input<String> integrationServiceEnvironmentName,

  /// The resource group.
  required final pulumi.Input<String> resourceGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationServiceEnvironmentName': integrationServiceEnvironmentName,
      'resourceGroup': resourceGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationServiceEnvironmentName: pulumi.decodeInput(
        map['integrationServiceEnvironmentName'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
