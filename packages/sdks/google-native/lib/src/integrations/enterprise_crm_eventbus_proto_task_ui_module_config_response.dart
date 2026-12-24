// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Task author would use this type to configure a config module.
class const EnterpriseCrmEventbusProtoTaskUiModuleConfigResponse({
  /// ID of the config module.
  required final pulumi.Input<String> moduleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'moduleId': moduleId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      moduleId: pulumi.decodeInput(map['moduleId'], pulumi.decodeString),
    );
  }
}
