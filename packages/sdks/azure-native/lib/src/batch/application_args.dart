// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_batch_application_args_doc}
/// The set of arguments for Application.
/// {@endtemplate}
/// {@macro pulumi_batch_application_args_doc}
class const ApplicationArgs({
  /// A name for the Batch account which must be unique within the region. Batch account names must be between 3 and 24 characters in length and must use only numbers and lowercase letters. This name is used as part of the DNS name that is used to access the Batch service in the region in which the account is created. For example: http://accountname.region.batch.azure.com/.
  required final pulumi.Input<String> accountName,

  /// A value indicating whether packages within the application may be overwritten using the same version string.
  final pulumi.Input<bool?>? allowUpdates,

  /// The name of the application. This must be unique within the account.
  final pulumi.Input<String?>? applicationName,

  /// The package to use if a client requests the application but does not specify a version. This property can only be set to the name of an existing package.
  final pulumi.Input<String?>? defaultVersion,

  /// The display name for the application.
  final pulumi.Input<String?>? displayName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'allowUpdates': ?allowUpdates,
      'applicationName': ?applicationName,
      'defaultVersion': ?defaultVersion,
      'displayName': ?displayName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      allowUpdates: pulumi.decodeOptionalInput(
        map['allowUpdates'],
        pulumi.decodeBool,
      ),
      applicationName: pulumi.decodeOptionalInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      defaultVersion: pulumi.decodeOptionalInput(
        map['defaultVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
