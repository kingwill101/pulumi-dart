// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_targets.dart';
import 'parameter.dart';

/// Definition of StackInstances
class const StackInstances({
  /// The AWS OrganizationalUnitIds or Accounts for which to create stack instances in the specified Regions.
  final pulumi.Input<DeploymentTargets?>? deploymentTargets,

  /// A list of stack set parameters whose values you want to override in the selected stack instances.
  final pulumi.Input<List<Parameter>?>? parameterOverrides,

  /// The names of one or more Regions where you want to create stack instances using the specified AWS account(s).
  final pulumi.Input<List<String>?>? regions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentTargets':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentTargets,
            Map<String, dynamic>
          >(deploymentTargets, (value) => value.toMap()),
      'parameterOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<Parameter>,
            List<Map<String, dynamic>>
          >(
            parameterOverrides,
            (value) => pulumi.Input.encodeList<Parameter, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'regions': ?regions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentTargets: pulumi.decodeOptionalObjectInput(
        map['deploymentTargets'],
        DeploymentTargets.fromMap,
      ),
      parameterOverrides: pulumi.decodeOptionalInput(
        map['parameterOverrides'],
        (value) => pulumi.decodeObjectList(value, Parameter.fromMap),
      ),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
