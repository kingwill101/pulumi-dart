// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformAgentsByOpenaiApiKeyAgentTemplateModelAgreement({
  /// Description of the agreement
  final pulumi.Input<String?>? description,

  /// Name of the agreement
  final pulumi.Input<String?>? name,

  /// URL of the agreement
  final pulumi.Input<String?>? url,

  /// UUID of the agreement
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'url': ?url,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
