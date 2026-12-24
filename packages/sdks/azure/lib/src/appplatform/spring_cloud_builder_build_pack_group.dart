// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudBuilderBuildPackGroup({
  /// Specifies a list of the build pack's ID.
  final pulumi.Input<List<String>?>? buildPackIds,

  /// The name which should be used for this build pack group.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'buildPackIds': ?buildPackIds, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildPackIds: pulumi.decodeOptionalInput(
        map['buildPackIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
