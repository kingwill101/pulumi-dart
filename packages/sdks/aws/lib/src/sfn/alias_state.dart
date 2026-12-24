// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alias_routing_configuration.dart';

/// Input properties used for looking up and filtering Alias resources.
class const AliasState({
  /// ARN identifying your state machine alias.
  final pulumi.Input<String?>? arn,

  /// The date the state machine alias was created.
  final pulumi.Input<String?>? creationDate,

  /// Description of the alias.
  final pulumi.Input<String?>? description,

  /// Name for the alias you are creating.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The StateMachine alias' route configuration settings. Fields documented below
  final pulumi.Input<List<AliasRoutingConfiguration>?>? routingConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationDate': ?creationDate,
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'routingConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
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
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      creationDate: pulumi.decodeOptionalInput(
        map['creationDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routingConfigurations: pulumi.decodeOptionalInput(
        map['routingConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, AliasRoutingConfiguration.fromMap),
      ),
    );
  }
}
