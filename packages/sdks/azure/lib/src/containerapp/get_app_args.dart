// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerapp_get_app_get_app_args_doc}
/// Arguments for getApp.
/// {@endtemplate}
/// {@macro pulumi_containerapp_get_app_get_app_args_doc}
class const GetAppArgs({
  /// The name of the Container App.
  required final pulumi.Input<String> name,

  /// Should the data source read the secrets from the Container App? Defaults to `true`.
  final pulumi.Input<bool?>? readSecrets,

  /// The name of the Resource Group where this Container App exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'readSecrets': ?readSecrets,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      readSecrets: pulumi.decodeOptionalInput(
        map['readSecrets'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
