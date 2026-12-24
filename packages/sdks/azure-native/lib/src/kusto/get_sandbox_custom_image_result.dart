// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSandboxCustomImage.
class const GetSandboxCustomImageResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The base image name on which the custom image is built on top of. It can be one of the LanguageExtensionImageName (e.g.: 'Python3_10_8', 'Python3_10_8_DL') or the name of an existing custom image. Either this property or languageVersion should be specified.
  final String? baseImageName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The language name, for example Python.
  final String? language,

  /// The version of the language. Either this property or baseImageName should be specified.
  final String? languageVersion,

  /// The name of the resource
  final String? name,

  /// The provisioned state of the resource.
  final String? provisioningState,

  /// The requirements file content.
  final String? requirementsFileContent,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'baseImageName': ?baseImageName,
      'id': ?id,
      'language': ?language,
      'languageVersion': ?languageVersion,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'requirementsFileContent': ?requirementsFileContent,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      baseImageName: pulumi.decodeOptional(
        map['baseImageName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      language: pulumi.decodeOptional(map['language'], pulumi.decodeString),
      languageVersion: pulumi.decodeOptional(
        map['languageVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      requirementsFileContent: pulumi.decodeOptional(
        map['requirementsFileContent'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
