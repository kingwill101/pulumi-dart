// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_sandbox_custom_image_args_doc}
/// The set of arguments for SandboxCustomImage.
/// {@endtemplate}
/// {@macro pulumi_kusto_sandbox_custom_image_args_doc}
class const SandboxCustomImageArgs({
  /// The base image name on which the custom image is built on top of. It can be one of the LanguageExtensionImageName (e.g.: 'Python3_10_8', 'Python3_10_8_DL') or the name of an existing custom image. Either this property or languageVersion should be specified.
  final pulumi.Input<String?>? baseImageName,

  /// The name of the Kusto cluster.
  required final pulumi.Input<String> clusterName,

  /// The language name, for example Python.
  required final pulumi.Input<dynamic> language,

  /// The version of the language. Either this property or baseImageName should be specified.
  final pulumi.Input<String?>? languageVersion,

  /// The requirements file content.
  final pulumi.Input<String?>? requirementsFileContent,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the sandbox custom image.
  final pulumi.Input<String?>? sandboxCustomImageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseImageName': ?baseImageName,
      'clusterName': clusterName,
      'language': language,
      'languageVersion': ?languageVersion,
      'requirementsFileContent': ?requirementsFileContent,
      'resourceGroupName': resourceGroupName,
      'sandboxCustomImageName': ?sandboxCustomImageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseImageName: pulumi.decodeOptionalInput(
        map['baseImageName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      language: pulumi.decodeInput(map['language'], (value) => value),
      languageVersion: pulumi.decodeOptionalInput(
        map['languageVersion'],
        pulumi.decodeString,
      ),
      requirementsFileContent: pulumi.decodeOptionalInput(
        map['requirementsFileContent'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sandboxCustomImageName: pulumi.decodeOptionalInput(
        map['sandboxCustomImageName'],
        pulumi.decodeString,
      ),
    );
  }
}
