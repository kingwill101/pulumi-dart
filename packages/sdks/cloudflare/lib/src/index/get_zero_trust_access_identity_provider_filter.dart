// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessIdentityProviderFilter({
  /// Indicates to Access to only retrieve identity providers that have the System for Cross-Domain Identity Management (SCIM) enabled.
  final pulumi.Input<String?>? scimEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scimEnabled': ?scimEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scimEnabled: pulumi.decodeOptionalInput(
        map['scimEnabled'],
        pulumi.decodeString,
      ),
    );
  }
}
