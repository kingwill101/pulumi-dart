// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentPlatformAgentParentAgentDeployment({
  /// API Key value
  final pulumi.Input<String?>? createdAt,

  /// Name of the API Key
  final pulumi.Input<String?>? name,

  /// Status of the Deployment
  final pulumi.Input<String?>? status,

  /// Updated At timestamp for the Agent
  final pulumi.Input<String?>? updatedAt,

  /// Url of the Deployment
  final pulumi.Input<String?>? url,

  /// API Key value
  final pulumi.Input<String?>? uuid,

  /// Visibility of the Deployment
  final pulumi.Input<String?>? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'name': ?name,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'url': ?url,
      'uuid': ?uuid,
      'visibility': ?visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
      visibility: pulumi.decodeOptionalInput(
        map['visibility'],
        pulumi.decodeString,
      ),
    );
  }
}
