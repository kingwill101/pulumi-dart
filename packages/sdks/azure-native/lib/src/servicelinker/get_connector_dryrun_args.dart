// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicelinker_get_connector_dryrun_args_doc}
/// Arguments for getConnectorDryrun.
/// {@endtemplate}
/// {@macro pulumi_servicelinker_get_connector_dryrun_args_doc}
class const GetConnectorDryrunArgs({
  /// The name of dryrun.
  required final pulumi.Input<String> dryrunName,

  /// The name of Azure region.
  required final pulumi.Input<String> location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the target subscription.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dryrunName': dryrunName,
      'location': location,
      'resourceGroupName': resourceGroupName,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dryrunName: pulumi.decodeInput(map['dryrunName'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
