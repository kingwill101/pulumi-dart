// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ShareRecipient({
  /// Organization identifier.
  final pulumi.Input<String?>? organizationId,

  /// The account that will receive the share.
  final pulumi.Input<String?>? recipientAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationId': ?organizationId,
      'recipientAccountId': ?recipientAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      recipientAccountId: pulumi.decodeOptionalInput(
        map['recipientAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
