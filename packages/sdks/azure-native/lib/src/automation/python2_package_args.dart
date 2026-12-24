// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_link.dart';

/// {@template pulumi_automation_python2_package_args_doc}
/// The set of arguments for Python2Package.
/// {@endtemplate}
/// {@macro pulumi_automation_python2_package_args_doc}
class const Python2PackageArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// Gets or sets the module content link.
  required final pulumi.Input<ContentLink> contentLink,

  /// The python package name.
  final pulumi.Input<String?>? packageName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the tags attached to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'contentLink':
          pulumi.Input.mapInputValue<ContentLink, Map<String, dynamic>>(
            contentLink,
            (value) => value.toMap(),
          ),
      'packageName': ?packageName,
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
      contentLink: pulumi.decodeObjectInput(
        map['contentLink'],
        ContentLink.fromMap,
      ),
      packageName: pulumi.decodeOptionalInput(
        map['packageName'],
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
