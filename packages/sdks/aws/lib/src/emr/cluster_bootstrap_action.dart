// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterBootstrapAction({
  /// List of command line arguments to pass to the bootstrap action script.
  final pulumi.Input<List<String>?>? args,

  /// Name of the bootstrap action.
  required final pulumi.Input<String> name,

  /// Location of the script to run during a bootstrap action. Can be either a location in Amazon S3 or on a local file system.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'args': ?args, 'name': name, 'path': path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
