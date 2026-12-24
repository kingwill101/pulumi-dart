// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PagesProjectBuildImageAutoUpgrade({
  /// The retired build image major version the project is set to.
  final pulumi.Input<int?>? fromVersion,

  /// The build image major version the project's builds run on.
  final pulumi.Input<int?>? toVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fromVersion': ?fromVersion,
      'toVersion': ?toVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fromVersion: pulumi.decodeOptionalInput(
        map['fromVersion'],
        pulumi.decodeInt,
      ),
      toVersion: pulumi.decodeOptionalInput(map['toVersion'], pulumi.decodeInt),
    );
  }
}
