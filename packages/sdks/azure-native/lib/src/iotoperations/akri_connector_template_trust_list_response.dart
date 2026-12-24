// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorTemplateTrustList properties.
class const AkriConnectorTemplateTrustListResponse({
  /// The secret reference for certificates to trust.
  required final pulumi.Input<String> trustListSecretRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'trustListSecretRef': trustListSecretRef};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trustListSecretRef: pulumi.decodeInput(
        map['trustListSecretRef'],
        pulumi.decodeString,
      ),
    );
  }
}
