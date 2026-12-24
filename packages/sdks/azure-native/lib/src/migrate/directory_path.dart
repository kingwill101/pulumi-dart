// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Second level entity for virtual directories.
class const DirectoryPath({
  /// Gets or sets the physical path of the directory on the web server.
  final pulumi.Input<String?>? physical,

  /// Gets or sets the virtual path for the directory.
  final pulumi.Input<String?>? virtual,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'physical': ?physical, 'virtual': ?virtual};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      physical: pulumi.decodeOptionalInput(
        map['physical'],
        pulumi.decodeString,
      ),
      virtual: pulumi.decodeOptionalInput(map['virtual'], pulumi.decodeString),
    );
  }
}
