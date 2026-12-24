// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ManagedActiveDirectoryConfig contains all the parameters for connecting to Managed Active Directory.
class const ManagedActiveDirectoryConfig({
  /// The computer name is used as a prefix to the mount remote target. Example: if the computer_name is `my-computer`, the mount command will look like: `$mount -o vers=4,sec=krb5 my-computer.filestore.:`.
  final pulumi.Input<String?>? computer,

  /// Fully qualified domain name.
  final pulumi.Input<String?>? domain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'computer': ?computer, 'domain': ?domain};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computer: pulumi.decodeOptionalInput(
        map['computer'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
    );
  }
}
