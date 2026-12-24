// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_extension_config_item_response.dart';

/// Details about the usage of a deployment extension.
class const DeploymentExtensionResponse({
  /// The configuration used for deployment. The keys of this object should align with the extension config schema.
  final pulumi.Input<Map<String, DeploymentExtensionConfigItemResponse>?>?
  config,

  /// The configuration ID of the extension usage. It uniquely identifies a target the extension deploys to.
  final pulumi.Input<String?>? configId,

  /// The extension name.
  required final pulumi.Input<String> name,

  /// The extension version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, DeploymentExtensionConfigItemResponse>,
            Map<String, Map<String, dynamic>>
          >(
            config,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DeploymentExtensionConfigItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configId': ?configId,
      'name': name,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalInput(
        map['config'],
        (value) => pulumi.decodeObjectMap(
          value,
          DeploymentExtensionConfigItemResponse.fromMap,
        ),
      ),
      configId: pulumi.decodeOptionalInput(
        map['configId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
