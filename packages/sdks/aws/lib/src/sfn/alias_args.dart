// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alias_routing_configuration.dart';

/// {@template pulumi_sfn_alias_alias_args_doc}
/// The set of arguments for Alias.
/// {@endtemplate}
/// {@macro pulumi_sfn_alias_alias_args_doc}
class const AliasArgs({
  /// Description of the alias.
  final pulumi.Input<String?>? description,

  /// Name for the alias you are creating.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The StateMachine alias' route configuration settings. Fields documented below
  required final pulumi.Input<List<AliasRoutingConfiguration>>
  routingConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'routingConfigurations':
          pulumi.Input.mapInputValue<
            List<AliasRoutingConfiguration>,
            List<Map<String, dynamic>>
          >(
            routingConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AliasRoutingConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routingConfigurations: pulumi.decodeInput(
        map['routingConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, AliasRoutingConfiguration.fromMap),
      ),
    );
  }
}
