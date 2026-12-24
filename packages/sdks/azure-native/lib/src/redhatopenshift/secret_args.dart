// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redhatopenshift_secret_args_doc}
/// The set of arguments for Secret.
/// {@endtemplate}
/// {@macro pulumi_redhatopenshift_secret_args_doc}
class const SecretArgs({
  /// The name of the Secret resource.
  final pulumi.Input<String?>? childResourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the OpenShift cluster resource.
  required final pulumi.Input<String> resourceName,

  /// The Secrets Resources.
  final pulumi.Input<String?>? secretResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childResourceName': ?childResourceName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'secretResources': ?secretResources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      childResourceName: pulumi.decodeOptionalInput(
        map['childResourceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      secretResources: pulumi.decodeOptionalInput(
        map['secretResources'],
        pulumi.decodeString,
      ),
    );
  }
}
