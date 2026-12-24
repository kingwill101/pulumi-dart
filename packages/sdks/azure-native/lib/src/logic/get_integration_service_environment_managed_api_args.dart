// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_get_integration_service_environment_managed_api_args_doc}
/// Arguments for getIntegrationServiceEnvironmentManagedApi.
/// {@endtemplate}
/// {@macro pulumi_logic_get_integration_service_environment_managed_api_args_doc}
class const GetIntegrationServiceEnvironmentManagedApiArgs({
  /// The api name.
  required final pulumi.Input<String> apiName,

  /// The integration service environment name.
  required final pulumi.Input<String> integrationServiceEnvironmentName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiName': apiName,
      'integrationServiceEnvironmentName': integrationServiceEnvironmentName,
      'resourceGroup': resourceGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiName: pulumi.decodeInput(map['apiName'], pulumi.decodeString),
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
