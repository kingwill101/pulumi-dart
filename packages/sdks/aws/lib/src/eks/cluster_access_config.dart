// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterAccessConfig({
  /// The authentication mode for the cluster. Valid values are `CONFIG_MAP`, `API` or `API_AND_CONFIG_MAP`
  final pulumi.Input<String?>? authenticationMode,

  /// Whether or not to bootstrap the access config values to the cluster. Default is `true`.
  final pulumi.Input<bool?>? bootstrapClusterCreatorAdminPermissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMode': ?authenticationMode,
      'bootstrapClusterCreatorAdminPermissions':
          ?bootstrapClusterCreatorAdminPermissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMode: pulumi.decodeOptionalInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
      bootstrapClusterCreatorAdminPermissions: pulumi.decodeOptionalInput(
        map['bootstrapClusterCreatorAdminPermissions'],
        pulumi.decodeBool,
      ),
    );
  }
}
