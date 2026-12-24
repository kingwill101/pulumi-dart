// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed identity credential.
class const ManagedIdentityCredentialResponse({
  /// List of tags that can be used for describing the Credential.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Credential description.
  final pulumi.Input<String?>? description,

  /// The resource id of user assigned managed identity
  final pulumi.Input<String?>? resourceId,

  /// Type of credential.
  /// Expected value is 'ManagedIdentity'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'description': ?description,
      'resourceId': ?resourceId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
