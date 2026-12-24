// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WasmPluginVersion({
  /// (Output)
  /// Output only. The timestamp when the resource was created.
  final pulumi.Input<String?>? createTime,

  /// Optional. A human-readable description of the resource.
  final pulumi.Input<String?>? description,

  /// (Output)
  /// Output only. The resolved digest for the image specified in the image field. The digest is resolved during the creation of WasmPluginVersion resource.
  /// This field holds the digest value, regardless of whether a tag or digest was originally specified in the image field.
  final pulumi.Input<String?>? imageDigest,

  /// Optional. URI of the container image containing the plugin, stored in the Artifact Registry. When a new WasmPluginVersion resource is created, the digest of the container image is saved in the imageDigest field.
  /// When downloading an image, the digest value is used instead of an image tag.
  final pulumi.Input<String?>? imageUri,

  /// Optional. Set of labels associated with the WasmPlugin resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// A base64-encoded string containing the configuration for the plugin. The configuration is provided to the plugin at runtime through the ON_CONFIGURE callback.
  /// When a new WasmPluginVersion resource is created, the digest of the contents is saved in the pluginConfigDigest field.
  /// Conflics with pluginConfigUri.
  final pulumi.Input<String?>? pluginConfigData,

  /// (Output)
  /// Output only. This field holds the digest (usually checksum) value for the plugin configuration.
  /// The value is calculated based on the contents of pluginConfigData or the container image defined by the pluginConfigUri field.
  final pulumi.Input<String?>? pluginConfigDigest,

  /// URI of the plugin configuration stored in the Artifact Registry. The configuration is provided to the plugin at runtime through the ON_CONFIGURE callback.
  /// The container image must contain only a single file with the name plugin.config.
  /// When a new WasmPluginVersion resource is created, the digest of the container image is saved in the pluginConfigDigest field.
  /// Conflics with pluginConfigData.
  final pulumi.Input<String?>? pluginConfigUri,

  /// (Output)
  /// Output only. The timestamp when the resource was updated.
  final pulumi.Input<String?>? updateTime,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> versionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'imageDigest': ?imageDigest,
      'imageUri': ?imageUri,
      'labels': ?labels,
      'pluginConfigData': ?pluginConfigData,
      'pluginConfigDigest': ?pluginConfigDigest,
      'pluginConfigUri': ?pluginConfigUri,
      'updateTime': ?updateTime,
      'versionName': versionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      imageDigest: pulumi.decodeOptionalInput(
        map['imageDigest'],
        pulumi.decodeString,
      ),
      imageUri: pulumi.decodeOptionalInput(
        map['imageUri'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pluginConfigData: pulumi.decodeOptionalInput(
        map['pluginConfigData'],
        pulumi.decodeString,
      ),
      pluginConfigDigest: pulumi.decodeOptionalInput(
        map['pluginConfigDigest'],
        pulumi.decodeString,
      ),
      pluginConfigUri: pulumi.decodeOptionalInput(
        map['pluginConfigUri'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      versionName: pulumi.decodeInput(map['versionName'], pulumi.decodeString),
    );
  }
}
