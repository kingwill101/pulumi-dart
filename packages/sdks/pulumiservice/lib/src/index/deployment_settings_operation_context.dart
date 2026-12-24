// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'operation_context_oidc.dart';
import 'operation_context_options.dart';
import 'operation_context_service_principal.dart';

/// Settings related to the Pulumi operation environment during the deployment.
class const DeploymentSettingsOperationContext({
  /// Environment variables to set for the deployment.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// Deployments OIDC configuration for obtaining cloud credentials during the deployment. Pulumi ESC is the recommended way to supply cloud credentials to Pulumi Deployments. Deployments OIDC still fits when a customer-managed runner can't reach Pulumi Cloud to use ESC, or when pre-run commands need credentials and aren't wrapped in `pulumi env run`. See [Supplying Cloud Credentials to Pulumi Deployments](https://www.pulumi.com/docs/deployments/guides/cloud-credentials/).
  final pulumi.Input<OperationContextOIDC?>? oidc,

  /// Options to override default behavior during the deployment.
  final pulumi.Input<OperationContextOptions?>? options,

  /// Shell commands to run before the Pulumi operation executes.
  final pulumi.Input<List<String>?>? preRunCommands,

  /// The ID of the stack's deployment role. It limits only automatic deployments, such as those started by a git push or a schedule; a deployment started from the Pulumi Cloud console or the REST API runs with the permissions of whoever starts it. Use `getOrganizationRole` to look up a role's ID by its name. Organizations with custom roles can pick any role; others can pick the built-in Reader, Maintainer or Admin role. You need every permission of the role. Conflicts with `servicePrincipal`.
  final pulumi.Input<String?>? roleId,

  /// The service principal the deployments run as, with the access it holds. Pulumi Cloud requires it to have write access to the stack, and open access to the environments the stack imports, and you need every permission it holds. Conflicts with `roleId`.
  final pulumi.Input<OperationContextServicePrincipal?>? servicePrincipal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentVariables': ?environmentVariables,
      'oidc':
          ?pulumi.Input.mapOptionalInputValue<
            OperationContextOIDC,
            Map<String, dynamic>
          >(oidc, (value) => value.toMap()),
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            OperationContextOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'preRunCommands': ?preRunCommands,
      'roleId': ?roleId,
      'servicePrincipal':
          ?pulumi.Input.mapOptionalInputValue<
            OperationContextServicePrincipal,
            Map<String, dynamic>
          >(servicePrincipal, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      oidc: pulumi.decodeOptionalObjectInput(
        map['oidc'],
        OperationContextOIDC.fromMap,
      ),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        OperationContextOptions.fromMap,
      ),
      preRunCommands: pulumi.decodeOptionalInput(
        map['preRunCommands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleId: pulumi.decodeOptionalInput(map['roleId'], pulumi.decodeString),
      servicePrincipal: pulumi.decodeOptionalObjectInput(
        map['servicePrincipal'],
        OperationContextServicePrincipal.fromMap,
      ),
    );
  }
}
