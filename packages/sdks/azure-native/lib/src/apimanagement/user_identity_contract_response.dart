// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// User identity details.
class const UserIdentityContractResponse({
  /// Identifier value within provider.
  final pulumi.Input<String?>? id,

  /// Identity provider name.
  final pulumi.Input<String?>? provider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'provider': ?provider};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      provider: pulumi.decodeOptionalInput(
        map['provider'],
        pulumi.decodeString,
      ),
    );
  }
}
