// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connector_template_helm_auth_secret_ref_response.dart';

/// AkriConnectorTemplateHelmContainerRegistrySettings properties.
class const AkriConnectorTemplateHelmContainerRegistrySettingsResponse({
  /// Optional reference to a secret in the same namespace to use for pulling the Helm chart.
  final pulumi.Input<AkriConnectorTemplateHelmAuthSecretRefResponse?>?
  authSecretRef,

  /// The registry to use for the Helm chart.
  required final pulumi.Input<String> registry,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authSecretRef':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorTemplateHelmAuthSecretRefResponse,
            Map<String, dynamic>
          >(authSecretRef, (value) => value.toMap()),
      'registry': registry,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authSecretRef: pulumi.decodeOptionalObjectInput(
        map['authSecretRef'],
        AkriConnectorTemplateHelmAuthSecretRefResponse.fromMap,
      ),
      registry: pulumi.decodeInput(map['registry'], pulumi.decodeString),
    );
  }
}
