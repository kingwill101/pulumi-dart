// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'acl_config_idp_config.dart';

/// {@template pulumi_discoveryengine_acl_config_acl_config_args_doc}
/// The set of arguments for AclConfig.
/// {@endtemplate}
/// {@macro pulumi_discoveryengine_acl_config_acl_config_args_doc}
class const AclConfigArgs({
  /// Identity provider config.
  /// Structure is documented below.
  final pulumi.Input<AclConfigIdpConfig?>? idpConfig,

  /// The geographic location where the data store should reside. The value can
  /// only be one of "global", "us" and "eu".
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AclConfigIdpConfig,
            Map<String, dynamic>
          >(idpConfig, (value) => value.toMap()),
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idpConfig: pulumi.decodeOptionalObjectInput(
        map['idpConfig'],
        AclConfigIdpConfig.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
