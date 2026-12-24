// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsVirtualMachineGalleryApplication({
  /// Specifies whether the version will be automatically updated for the VM when a new Gallery Application version is available in PIR/SIG. Defaults to `false`.
  final pulumi.Input<bool?>? automaticUpgradeEnabled,

  /// Specifies the URI to an Azure Blob that will replace the default configuration for the package if provided.
  final pulumi.Input<String?>? configurationBlobUri,

  /// Specifies the order in which the packages have to be installed. Possible values are between `0` and `2147483647`. Defaults to `0`.
  final pulumi.Input<int?>? order,

  /// Specifies a passthrough value for more generic context. This field can be any valid `string` value.
  final pulumi.Input<String?>? tag,

  /// Specifies whether any failure for any operation in the VmApplication will fail the deployment of the VM. Defaults to `false`.
  final pulumi.Input<bool?>? treatFailureAsDeploymentFailureEnabled,

  /// Specifies the Gallery Application Version resource ID.
  required final pulumi.Input<String> versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticUpgradeEnabled': ?automaticUpgradeEnabled,
      'configurationBlobUri': ?configurationBlobUri,
      'order': ?order,
      'tag': ?tag,
      'treatFailureAsDeploymentFailureEnabled':
          ?treatFailureAsDeploymentFailureEnabled,
      'versionId': versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticUpgradeEnabled: pulumi.decodeOptionalInput(
        map['automaticUpgradeEnabled'],
        pulumi.decodeBool,
      ),
      configurationBlobUri: pulumi.decodeOptionalInput(
        map['configurationBlobUri'],
        pulumi.decodeString,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeInt),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      treatFailureAsDeploymentFailureEnabled: pulumi.decodeOptionalInput(
        map['treatFailureAsDeploymentFailureEnabled'],
        pulumi.decodeBool,
      ),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
    );
  }
}
