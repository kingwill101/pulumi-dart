// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_python3_package_python3_package_args_doc}
/// The set of arguments for Python3Package.
/// {@endtemplate}
/// {@macro pulumi_automation_python3_package_python3_package_args_doc}
class const Python3PackageArgs({
  /// The name of the automation account in which the Python3 Package is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> automationAccountName,

  /// The URL of the python package. Changing this forces a new Automation Python3 Package to be created.
  required final pulumi.Input<String> contentUri,

  /// Specify the version of the python3 package. The value should meet the system.version class format like `1.1.1`. Changing this forces a new Automation Python3 Package to be created.
  final pulumi.Input<String?>? contentVersion,

  /// Specify the hash algorithm used to hash the content of the python3 package. Changing this forces a new Automation Python3 Package to be created.
  final pulumi.Input<String?>? hashAlgorithm,

  /// Specity the hash value of the content. Changing this forces a new Automation Python3 Package to be created.
  final pulumi.Input<String?>? hashValue,

  /// The name which should be used for this Automation Python3 Package. Changing this forces a new Automation Python3 Package to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which the Python3 Package is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags which should be assigned to the Automation Python3 Package.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'contentUri': contentUri,
      'contentVersion': ?contentVersion,
      'hashAlgorithm': ?hashAlgorithm,
      'hashValue': ?hashValue,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      contentUri: pulumi.decodeInput(map['contentUri'], pulumi.decodeString),
      contentVersion: pulumi.decodeOptionalInput(
        map['contentVersion'],
        pulumi.decodeString,
      ),
      hashAlgorithm: pulumi.decodeOptionalInput(
        map['hashAlgorithm'],
        pulumi.decodeString,
      ),
      hashValue: pulumi.decodeOptionalInput(
        map['hashValue'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
