// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The provider authentication.
class const ResourceProviderManifestPropertiesProviderAuthenticationResponse({
  /// The allowed audiences.
  required final pulumi.Input<List<String>> allowedAudiences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allowedAudiences': allowedAudiences};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAudiences: pulumi.decodeInput(
        map['allowedAudiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
