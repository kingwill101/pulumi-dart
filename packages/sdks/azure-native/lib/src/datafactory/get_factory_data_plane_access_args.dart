// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_get_factory_data_plane_access_args_doc}
/// Arguments for getFactoryDataPlaneAccess.
/// {@endtemplate}
/// {@macro pulumi_datafactory_get_factory_data_plane_access_args_doc}
class const GetFactoryDataPlaneAccessArgs({
  /// The resource path to get access relative to factory. Currently only empty string is supported which corresponds to the factory resource.
  final pulumi.Input<String?>? accessResourcePath,

  /// Expiration time for the token. Maximum duration for the token is eight hours and by default the token will expire in eight hours.
  final pulumi.Input<String?>? expireTime,

  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The string with permissions for Data Plane access. Currently only 'r' is supported which grants read only access.
  final pulumi.Input<String?>? permissions,

  /// The name of the profile. Currently only the default is supported. The default value is DefaultProfile.
  final pulumi.Input<String?>? profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Start time for the token. If not specified the current time will be used.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessResourcePath': ?accessResourcePath,
      'expireTime': ?expireTime,
      'factoryName': factoryName,
      'permissions': ?permissions,
      'profileName': ?profileName,
      'resourceGroupName': resourceGroupName,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessResourcePath: pulumi.decodeOptionalInput(
        map['accessResourcePath'],
        pulumi.decodeString,
      ),
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        pulumi.decodeString,
      ),
      profileName: pulumi.decodeOptionalInput(
        map['profileName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
