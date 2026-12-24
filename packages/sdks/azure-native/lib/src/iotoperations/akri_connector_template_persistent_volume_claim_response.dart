// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorTemplatePersistentVolumeClaim properties.
class const AkriConnectorTemplatePersistentVolumeClaimResponse({
  /// The name of the persistent volume claim.
  required final pulumi.Input<String> claimName,

  /// The mount path for the persistent volume claim.
  required final pulumi.Input<String> mountPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'claimName': claimName, 'mountPath': mountPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claimName: pulumi.decodeInput(map['claimName'], pulumi.decodeString),
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
    );
  }
}
