// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for action
class const ActionConfigurationResponse({
  /// The access level of the action
  final pulumi.Input<String?>? accessLevel,

  /// The identity used by the action
  final pulumi.Input<String?>? identity,

  /// The mode of the action
  final pulumi.Input<String?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLevel': ?accessLevel,
      'identity': ?identity,
      'mode': ?mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLevel: pulumi.decodeOptionalInput(
        map['accessLevel'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
    );
  }
}
