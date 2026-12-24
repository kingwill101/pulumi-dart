// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_batch_application_package_args_doc}
/// The set of arguments for ApplicationPackage.
/// {@endtemplate}
/// {@macro pulumi_batch_application_package_args_doc}
class const ApplicationPackageArgs({
  /// A name for the Batch account which must be unique within the region. Batch account names must be between 3 and 24 characters in length and must use only numbers and lowercase letters. This name is used as part of the DNS name that is used to access the Batch service in the region in which the account is created. For example: http://accountname.region.batch.azure.com/.
  required final pulumi.Input<String> accountName,

  /// The name of the application. This must be unique within the account.
  required final pulumi.Input<String> applicationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The version of the application.
  final pulumi.Input<String?>? versionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'applicationName': applicationName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'versionName': ?versionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      applicationName: pulumi.decodeInput(
        map['applicationName'],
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
      versionName: pulumi.decodeOptionalInput(
        map['versionName'],
        pulumi.decodeString,
      ),
    );
  }
}
