// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_alias_routing_configuration.dart';

/// Result data returned by getAlias.
class const GetAliasResult({
  /// ARN identifying the State Machine alias.
  final String? arn,

  /// Date the state machine Alias was created.
  final String? creationDate,

  /// Description of state machine alias.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? region,

  /// Routing Configuration of state machine alias
  final List<GetAliasRoutingConfiguration>? routingConfigurations,
  final String? statemachineArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationDate': ?creationDate,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'routingConfigurations': ?switch (routingConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAliasRoutingConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'statemachineArn': ?statemachineArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      routingConfigurations: pulumi.decodeOptional(
        map['routingConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAliasRoutingConfiguration.fromMap,
        ),
      ),
      statemachineArn: pulumi.decodeOptional(
        map['statemachineArn'],
        pulumi.decodeString,
      ),
    );
  }
}
