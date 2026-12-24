// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dependency cache settings for the deployment
class DeploymentSettingsCacheOptions {
  /// Enable dependency caching
  final pulumi.Input<bool?>? enable;

  /// Creates a new [DeploymentSettingsCacheOptions].
  /// [enable] Enable dependency caching
  new({pulumi.Input<bool?>? enable})
    : enable = enable ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enable': ?enable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
    );
  }
}
