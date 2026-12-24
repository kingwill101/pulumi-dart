// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'awsoidcconfiguration.dart';
import 'azure_oidcconfiguration.dart';
import 'gcpoidcconfiguration.dart';

/// Deployments OIDC configuration for obtaining cloud credentials during a deployment.
///
/// Pulumi ESC is the recommended way to supply cloud credentials to Pulumi Deployments. Deployments OIDC predates Pulumi ESC and still works, but for most users ESC is the better choice. Deployments OIDC is still a good fit when:
///
/// - A customer-managed runner can't reach Pulumi Cloud over the network to use ESC.
/// - Pre-run commands need credentials. An ESC environment applies only to the Pulumi operation itself, unless the command is wrapped in `pulumi env run`.
///
/// See [Supplying Cloud Credentials to Pulumi Deployments](https://www.pulumi.com/docs/deployments/guides/cloud-credentials/).
class const OperationContextOIDC({
  /// AWS-specific OIDC configuration.
  final pulumi.Input<AWSOIDCConfiguration?>? aws,

  /// Azure-specific OIDC configuration.
  final pulumi.Input<AzureOIDCConfiguration?>? azure,

  /// GCP-specific OIDC configuration.
  final pulumi.Input<GCPOIDCConfiguration?>? gcp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aws':
          ?pulumi.Input.mapOptionalInputValue<
            AWSOIDCConfiguration,
            Map<String, dynamic>
          >(aws, (value) => value.toMap()),
      'azure':
          ?pulumi.Input.mapOptionalInputValue<
            AzureOIDCConfiguration,
            Map<String, dynamic>
          >(azure, (value) => value.toMap()),
      'gcp':
          ?pulumi.Input.mapOptionalInputValue<
            GCPOIDCConfiguration,
            Map<String, dynamic>
          >(gcp, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aws: pulumi.decodeOptionalObjectInput(
        map['aws'],
        AWSOIDCConfiguration.fromMap,
      ),
      azure: pulumi.decodeOptionalObjectInput(
        map['azure'],
        AzureOIDCConfiguration.fromMap,
      ),
      gcp: pulumi.decodeOptionalObjectInput(
        map['gcp'],
        GCPOIDCConfiguration.fromMap,
      ),
    );
  }
}
