// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_web_app_deployment_slot_args_doc}
/// The set of arguments for WebAppDeploymentSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_deployment_slot_args_doc}
class const WebAppDeploymentSlotArgs({
  /// True if deployment is currently active, false if completed and null if not started.
  final pulumi.Input<bool?>? active,

  /// Who authored the deployment.
  final pulumi.Input<String?>? author,

  /// Author email.
  final pulumi.Input<String?>? authorEmail,

  /// Who performed the deployment.
  final pulumi.Input<String?>? deployer,

  /// Details on deployment.
  final pulumi.Input<String?>? details,

  /// End time.
  final pulumi.Input<String?>? endTime,

  /// Deployment ID.
  final pulumi.Input<String?>? id,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Details about deployment status.
  final pulumi.Input<String?>? message,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the deployment slot. If a slot is not specified, the API gets a deployment for the production slot.
  required final pulumi.Input<String> slot,

  /// Start time.
  final pulumi.Input<String?>? startTime,

  /// Deployment status.
  final pulumi.Input<int?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'author': ?author,
      'authorEmail': ?authorEmail,
      'deployer': ?deployer,
      'details': ?details,
      'endTime': ?endTime,
      'id': ?id,
      'kind': ?kind,
      'message': ?message,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'slot': slot,
      'startTime': ?startTime,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      author: pulumi.decodeOptionalInput(map['author'], pulumi.decodeString),
      authorEmail: pulumi.decodeOptionalInput(
        map['authorEmail'],
        pulumi.decodeString,
      ),
      deployer: pulumi.decodeOptionalInput(
        map['deployer'],
        pulumi.decodeString,
      ),
      details: pulumi.decodeOptionalInput(map['details'], pulumi.decodeString),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeInt),
    );
  }
}
