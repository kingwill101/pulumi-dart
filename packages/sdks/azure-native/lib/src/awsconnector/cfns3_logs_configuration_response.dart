// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of CFNS3LogsConfiguration
class const CFNS3LogsConfigurationResponse({
  /// Property enable
  final pulumi.Input<bool?>? enable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enable': ?enable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
    );
  }
}
