// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redhatopenshift_sync_set_args_doc}
/// The set of arguments for SyncSet.
/// {@endtemplate}
/// {@macro pulumi_redhatopenshift_sync_set_args_doc}
class const SyncSetArgs({
  /// The name of the SyncSet resource.
  final pulumi.Input<String?>? childResourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the OpenShift cluster resource.
  required final pulumi.Input<String> resourceName,

  /// Resources represents the SyncSets configuration.
  final pulumi.Input<String?>? resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childResourceName': ?childResourceName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'resources': ?resources,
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
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        pulumi.decodeString,
      ),
    );
  }
}
