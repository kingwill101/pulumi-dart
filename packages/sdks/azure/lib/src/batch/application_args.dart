// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_batch_application_application_args_doc}
/// The set of arguments for Application.
/// {@endtemplate}
/// {@macro pulumi_batch_application_application_args_doc}
class const ApplicationArgs({
  /// The name of the Batch account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> accountName,

  /// A value indicating whether packages within the application may be overwritten using the same version string. Defaults to `true`.
  final pulumi.Input<bool?>? allowUpdates,

  /// The package to use if a client requests the application but does not specify a version. This property can only be set to the name of an existing package.
  final pulumi.Input<String?>? defaultVersion,

  /// The display name for the application.
  final pulumi.Input<String?>? displayName,

  /// The name of the application. This must be unique within the account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group that contains the Batch account. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'allowUpdates': ?allowUpdates,
      'defaultVersion': ?defaultVersion,
      'displayName': ?displayName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      allowUpdates: pulumi.decodeOptionalInput(
        map['allowUpdates'],
        pulumi.decodeBool,
      ),
      defaultVersion: pulumi.decodeOptionalInput(
        map['defaultVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
