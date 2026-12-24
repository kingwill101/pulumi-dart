// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Context({
  /// Resources to use for build context.
  ///
  /// The location can be:
  /// * A relative or absolute path to a local directory (`.`, `./app`,
  /// `/app`, etc.).
  /// * A remote URL of a Git repository, tarball, or plain text file
  /// (`https://github.com/user/myrepo.git`, `http://server/context.tar.gz`,
  /// etc.).
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': location};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
