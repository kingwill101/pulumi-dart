// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Depends on profile definition.
class const DependsOnProfileResponse({
  /// Application installation operation dependency.
  final pulumi.Input<List<String>?>? installDependsOn,

  /// Application deletion operation dependency.
  final pulumi.Input<List<String>?>? uninstallDependsOn,

  /// Application update operation dependency.
  final pulumi.Input<List<String>?>? updateDependsOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'installDependsOn': ?installDependsOn,
      'uninstallDependsOn': ?uninstallDependsOn,
      'updateDependsOn': ?updateDependsOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      installDependsOn: pulumi.decodeOptionalInput(
        map['installDependsOn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uninstallDependsOn: pulumi.decodeOptionalInput(
        map['uninstallDependsOn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updateDependsOn: pulumi.decodeOptionalInput(
        map['updateDependsOn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
