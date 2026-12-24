// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SharedDirectoryAccepter resources.
class const SharedDirectoryAccepterState({
  /// Method used when sharing a directory (i.e., `ORGANIZATIONS` or `HANDSHAKE`).
  final pulumi.Input<String?>? method,

  /// Message sent by the directory owner to the directory consumer to help the directory consumer administrator determine whether to approve or reject the share invitation.
  final pulumi.Input<String?>? notes,

  /// Account identifier of the directory owner.
  final pulumi.Input<String?>? ownerAccountId,

  /// Identifier of the Managed Microsoft AD directory from the perspective of the directory owner.
  final pulumi.Input<String?>? ownerDirectoryId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of the directory that is stored in the directory consumer account that corresponds to the shared directory in the owner account.
  final pulumi.Input<String?>? sharedDirectoryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'method': ?method,
      'notes': ?notes,
      'ownerAccountId': ?ownerAccountId,
      'ownerDirectoryId': ?ownerDirectoryId,
      'region': ?region,
      'sharedDirectoryId': ?sharedDirectoryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      ownerAccountId: pulumi.decodeOptionalInput(
        map['ownerAccountId'],
        pulumi.decodeString,
      ),
      ownerDirectoryId: pulumi.decodeOptionalInput(
        map['ownerDirectoryId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sharedDirectoryId: pulumi.decodeOptionalInput(
        map['sharedDirectoryId'],
        pulumi.decodeString,
      ),
    );
  }
}
