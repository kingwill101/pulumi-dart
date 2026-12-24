// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_link.dart';
import 'tracked_resource.dart';

/// {@template pulumi_automation_package_args_doc}
/// The set of arguments for Package.
/// {@endtemplate}
/// {@macro pulumi_automation_package_args_doc}
class const PackageArgs({
  /// The resource model definition for an Azure Resource Manager tracked top level resource which has 'tags' and a 'location'
  final pulumi.Input<TrackedResource?>? allOf,

  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// Gets or sets the package content link.
  required final pulumi.Input<ContentLink> contentLink,

  /// The Package name.
  final pulumi.Input<String?>? packageName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Runtime Environment.
  required final pulumi.Input<String> runtimeEnvironmentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allOf':
          ?pulumi.Input.mapOptionalInputValue<
            TrackedResource,
            Map<String, dynamic>
          >(allOf, (value) => value.toMap()),
      'automationAccountName': automationAccountName,
      'contentLink':
          pulumi.Input.mapInputValue<ContentLink, Map<String, dynamic>>(
            contentLink,
            (value) => value.toMap(),
          ),
      'packageName': ?packageName,
      'resourceGroupName': resourceGroupName,
      'runtimeEnvironmentName': runtimeEnvironmentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allOf: pulumi.decodeOptionalObjectInput(
        map['allOf'],
        TrackedResource.fromMap,
      ),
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
      runtimeEnvironmentName: pulumi.decodeInput(
        map['runtimeEnvironmentName'],
        pulumi.decodeString,
      ),
    );
  }
}
