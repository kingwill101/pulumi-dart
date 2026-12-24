// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPagesProjectsResultBuildImageAutoUpgrade({
  /// The retired build image major version the project is set to.
  required final pulumi.Input<int> fromVersion,

  /// The build image major version the project's builds run on.
  required final pulumi.Input<int> toVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fromVersion': fromVersion,
      'toVersion': toVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fromVersion: pulumi.decodeInput(map['fromVersion'], pulumi.decodeInt),
      toVersion: pulumi.decodeInput(map['toVersion'], pulumi.decodeInt),
    );
  }
}
