// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource properties when type is Azure Key Vault
class const AzureKeyVaultPropertiesResponse({
  /// True if connect via Kubernetes CSI Driver.
  final pulumi.Input<bool?>? connectAsKubernetesCsiDriver,

  /// The azure resource type.
  /// Expected value is 'KeyVault'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectAsKubernetesCsiDriver': ?connectAsKubernetesCsiDriver,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectAsKubernetesCsiDriver: pulumi.decodeOptionalInput(
        map['connectAsKubernetesCsiDriver'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
