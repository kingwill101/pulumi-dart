// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'shared_directory_target.dart';

/// Input properties used for looking up and filtering SharedDirectory resources.
class const SharedDirectoryState({
  /// Identifier of the Managed Microsoft AD directory that you want to share with other accounts.
  final pulumi.Input<String?>? directoryId,

  /// Method used when sharing a directory. Valid values are `ORGANIZATIONS` and `HANDSHAKE`. Default is `HANDSHAKE`.
  final pulumi.Input<String?>? method,

  /// Message sent by the directory owner to the directory consumer to help the directory consumer administrator determine whether to approve or reject the share invitation.
  final pulumi.Input<String?>? notes,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of the directory that is stored in the directory consumer account that corresponds to the shared directory in the owner account.
  final pulumi.Input<String?>? sharedDirectoryId,

  /// Identifier for the directory consumer account with whom the directory is to be shared. See below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<SharedDirectoryTarget?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directoryId': ?directoryId,
      'method': ?method,
      'notes': ?notes,
      'region': ?region,
      'sharedDirectoryId': ?sharedDirectoryId,
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            SharedDirectoryTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directoryId: pulumi.decodeOptionalInput(
        map['directoryId'],
        pulumi.decodeString,
      ),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sharedDirectoryId: pulumi.decodeOptionalInput(
        map['sharedDirectoryId'],
        pulumi.decodeString,
      ),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        SharedDirectoryTarget.fromMap,
      ),
    );
  }
}
