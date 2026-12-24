// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_deployment_safeguard_args_doc}
/// The set of arguments for DeploymentSafeguard.
/// {@endtemplate}
/// {@macro pulumi_containerservice_deployment_safeguard_args_doc}
class const DeploymentSafeguardArgs({
  /// User defined list of namespaces to exclude from Deployment Safeguards. Deployments in these namespaces will not be checked against any safeguards
  final pulumi.Input<List<String>?>? excludedNamespaces,

  /// The deployment safeguards level. Possible values are Warn and Enforce
  required final pulumi.Input<dynamic> level,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedNamespaces': ?excludedNamespaces,
      'level': level,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedNamespaces: pulumi.decodeOptionalInput(
        map['excludedNamespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      level: pulumi.decodeInput(map['level'], (value) => value),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
