// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterAccessConfig({
  /// Values returned are `CONFIG_MAP`, `API` or `API_AND_CONFIG_MAP`
  required final pulumi.Input<String> authenticationMode,

  /// Default to `true`.
  required final pulumi.Input<bool> bootstrapClusterCreatorAdminPermissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMode': authenticationMode,
      'bootstrapClusterCreatorAdminPermissions':
          bootstrapClusterCreatorAdminPermissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMode: pulumi.decodeInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
      bootstrapClusterCreatorAdminPermissions: pulumi.decodeInput(
        map['bootstrapClusterCreatorAdminPermissions'],
        pulumi.decodeBool,
      ),
    );
  }
}
