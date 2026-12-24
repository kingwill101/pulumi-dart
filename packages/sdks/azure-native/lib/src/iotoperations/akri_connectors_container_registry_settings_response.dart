// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connectors_image_pull_secret_response.dart';

/// AkriConnectorsContainerRegistry properties.
class const AkriConnectorsContainerRegistrySettingsResponse({
  /// Optional list of references to secrets in the same namespace to use for pulling the connector image.
  final pulumi.Input<List<AkriConnectorsImagePullSecretResponse>?>?
  imagePullSecrets,

  /// The container registry to use for the artifact.
  required final pulumi.Input<String> registry,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imagePullSecrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<AkriConnectorsImagePullSecretResponse>,
            List<Map<String, dynamic>>
          >(
            imagePullSecrets,
            (value) =>
                pulumi.Input.encodeList<
                  AkriConnectorsImagePullSecretResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'registry': registry,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imagePullSecrets: pulumi.decodeOptionalInput(
        map['imagePullSecrets'],
        (value) => pulumi.decodeObjectList(
          value,
          AkriConnectorsImagePullSecretResponse.fromMap,
        ),
      ),
      registry: pulumi.decodeInput(map['registry'], pulumi.decodeString),
    );
  }
}
