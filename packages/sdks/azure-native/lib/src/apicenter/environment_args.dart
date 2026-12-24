// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_server.dart';
import 'onboarding.dart';

/// {@template pulumi_apicenter_environment_args_doc}
/// The set of arguments for Environment.
/// {@endtemplate}
/// {@macro pulumi_apicenter_environment_args_doc}
class const EnvironmentArgs({
  /// The custom metadata defined for API catalog entities.
  final pulumi.Input<dynamic>? customProperties,

  /// The environment description.
  final pulumi.Input<String?>? description,

  /// The name of the environment.
  final pulumi.Input<String?>? environmentName,

  /// Environment kind.
  required final pulumi.Input<dynamic> kind,

  /// Environment onboarding information
  final pulumi.Input<Onboarding?>? onboarding,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Server information of the environment.
  final pulumi.Input<EnvironmentServer?>? server,

  /// The name of Azure API Center service.
  required final pulumi.Input<String> serviceName,

  /// Environment title.
  required final pulumi.Input<String> title,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProperties': ?customProperties,
      'description': ?description,
      'environmentName': ?environmentName,
      'kind': kind,
      'onboarding':
          ?pulumi.Input.mapOptionalInputValue<Onboarding, Map<String, dynamic>>(
            onboarding,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'server':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentServer,
            Map<String, dynamic>
          >(server, (value) => value.toMap()),
      'serviceName': serviceName,
      'title': title,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeOptionalInput(
        map['customProperties'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentName: pulumi.decodeOptionalInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], (value) => value),
      onboarding: pulumi.decodeOptionalObjectInput(
        map['onboarding'],
        Onboarding.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeOptionalObjectInput(
        map['server'],
        EnvironmentServer.fromMap,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
