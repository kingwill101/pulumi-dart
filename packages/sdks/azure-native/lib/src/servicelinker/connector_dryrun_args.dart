// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_or_update_dryrun_parameters.dart';

/// {@template pulumi_servicelinker_connector_dryrun_args_doc}
/// The set of arguments for ConnectorDryrun.
/// {@endtemplate}
/// {@macro pulumi_servicelinker_connector_dryrun_args_doc}
class const ConnectorDryrunArgs({
  /// The name of dryrun.
  final pulumi.Input<String?>? dryrunName,

  /// The name of Azure region.
  required final pulumi.Input<String> location,

  /// The parameters of the dryrun
  final pulumi.Input<CreateOrUpdateDryrunParameters?>? parameters,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the target subscription.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dryrunName': ?dryrunName,
      'location': location,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            CreateOrUpdateDryrunParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dryrunName: pulumi.decodeOptionalInput(
        map['dryrunName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        CreateOrUpdateDryrunParameters.fromMap,
      ),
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
