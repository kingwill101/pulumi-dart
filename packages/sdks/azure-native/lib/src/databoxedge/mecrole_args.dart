// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asymmetric_encrypted_secret.dart';

/// {@template pulumi_databoxedge_mecrole_args_doc}
/// The set of arguments for MECRole.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_mecrole_args_doc}
class const MECRoleArgs({
  /// Activation key of the MEC.
  final pulumi.Input<AsymmetricEncryptedSecret?>? connectionString,

  /// Controller Endpoint.
  final pulumi.Input<String?>? controllerEndpoint,

  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// Role type.
  /// Expected value is 'MEC'.
  required final pulumi.Input<String> kind,

  /// The role name.
  final pulumi.Input<String?>? name,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Unique Id of the Resource.
  final pulumi.Input<String?>? resourceUniqueId,

  /// Role status.
  required final pulumi.Input<dynamic> roleStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString':
          ?pulumi.Input.mapOptionalInputValue<
            AsymmetricEncryptedSecret,
            Map<String, dynamic>
          >(connectionString, (value) => value.toMap()),
      'controllerEndpoint': ?controllerEndpoint,
      'deviceName': deviceName,
      'kind': kind,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'resourceUniqueId': ?resourceUniqueId,
      'roleStatus': roleStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptionalObjectInput(
        map['connectionString'],
        AsymmetricEncryptedSecret.fromMap,
      ),
      controllerEndpoint: pulumi.decodeOptionalInput(
        map['controllerEndpoint'],
        pulumi.decodeString,
      ),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceUniqueId: pulumi.decodeOptionalInput(
        map['resourceUniqueId'],
        pulumi.decodeString,
      ),
      roleStatus: pulumi.decodeInput(map['roleStatus'], (value) => value),
    );
  }
}
