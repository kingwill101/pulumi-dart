// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerapp_get_environment_storage_get_environment_storage_args_doc}
/// Arguments for getEnvironmentStorage.
/// {@endtemplate}
/// {@macro pulumi_containerapp_get_environment_storage_get_environment_storage_args_doc}
class const GetEnvironmentStorageArgs({
  /// The ID of the Container App Environment to which this storage belongs.
  required final pulumi.Input<String> containerAppEnvironmentId,

  /// The name of the Container App Environment Storage.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerAppEnvironmentId': containerAppEnvironmentId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerAppEnvironmentId: pulumi.decodeInput(
        map['containerAppEnvironmentId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
