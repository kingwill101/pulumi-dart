// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asymmetric_encrypted_secret.dart';

/// {@template pulumi_databoxedge_user_args_doc}
/// The set of arguments for User.
/// {@endtemplate}
/// {@macro pulumi_databoxedge_user_args_doc}
class const UserArgs({
  /// The device name.
  required final pulumi.Input<String> deviceName,

  /// The password details.
  final pulumi.Input<AsymmetricEncryptedSecret?>? encryptedPassword,

  /// The user name.
  final pulumi.Input<String?>? name,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// Type of the user.
  required final pulumi.Input<dynamic> userType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'encryptedPassword':
          ?pulumi.Input.mapOptionalInputValue<
            AsymmetricEncryptedSecret,
            Map<String, dynamic>
          >(encryptedPassword, (value) => value.toMap()),
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'userType': userType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      encryptedPassword: pulumi.decodeOptionalObjectInput(
        map['encryptedPassword'],
        AsymmetricEncryptedSecret.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      userType: pulumi.decodeInput(map['userType'], (value) => value),
    );
  }
}
