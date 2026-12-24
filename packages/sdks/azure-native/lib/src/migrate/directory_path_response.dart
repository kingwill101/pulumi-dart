// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Second level entity for virtual directories.
class const DirectoryPathResponse({
  /// Gets the ID.
  required final pulumi.Input<String> id,

  /// Gets or sets the physical path of the directory on the web server.
  final pulumi.Input<String?>? physical,

  /// Gets or sets the virtual path for the directory.
  final pulumi.Input<String?>? virtual,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'physical': ?physical,
      'virtual': ?virtual,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      physical: pulumi.decodeOptionalInput(
        map['physical'],
        pulumi.decodeString,
      ),
      virtual: pulumi.decodeOptionalInput(map['virtual'], pulumi.decodeString),
    );
  }
}
