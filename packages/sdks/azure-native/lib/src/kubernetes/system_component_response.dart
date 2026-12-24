// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// System Extension and its desired versions to be installed on the cluster resource.
class const SystemComponentResponse({
  /// Version of the system extension is currently installed on the cluster resource.
  required final pulumi.Input<String> currentVersion,

  /// Major Version of the system extension to be installed on the cluster resource.
  final pulumi.Input<int?>? majorVersion,

  /// Type of the system extension
  final pulumi.Input<String?>? type,

  /// Version of the system extension to be installed on the cluster resource.
  final pulumi.Input<String?>? userSpecifiedVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentVersion': currentVersion,
      'majorVersion': ?majorVersion,
      'type': ?type,
      'userSpecifiedVersion': ?userSpecifiedVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentVersion: pulumi.decodeInput(
        map['currentVersion'],
        pulumi.decodeString,
      ),
      majorVersion: pulumi.decodeOptionalInput(
        map['majorVersion'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userSpecifiedVersion: pulumi.decodeOptionalInput(
        map['userSpecifiedVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
