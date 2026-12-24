// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentPlatformAgentFunction({
  /// API Key value
  final pulumi.Input<String?>? apiKey,

  /// Created At timestamp for the Function
  final pulumi.Input<String?>? createdAt,

  /// Description of the Function
  final pulumi.Input<String?>? description,

  /// Name of function
  final pulumi.Input<String?>? faasname,

  /// Namespace of function
  final pulumi.Input<String?>? faasnamespace,

  /// Guardrail UUID for the Function
  final pulumi.Input<String?>? guardrailUuid,

  /// Name of function
  final pulumi.Input<String?>? name,

  /// Updated At timestamp for the Agent
  final pulumi.Input<String?>? updatedAt,

  /// Url of the Deployment
  final pulumi.Input<String?>? url,

  /// API Key value
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'createdAt': ?createdAt,
      'description': ?description,
      'faasname': ?faasname,
      'faasnamespace': ?faasnamespace,
      'guardrailUuid': ?guardrailUuid,
      'name': ?name,
      'updatedAt': ?updatedAt,
      'url': ?url,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      faasname: pulumi.decodeOptionalInput(
        map['faasname'],
        pulumi.decodeString,
      ),
      faasnamespace: pulumi.decodeOptionalInput(
        map['faasnamespace'],
        pulumi.decodeString,
      ),
      guardrailUuid: pulumi.decodeOptionalInput(
        map['guardrailUuid'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
