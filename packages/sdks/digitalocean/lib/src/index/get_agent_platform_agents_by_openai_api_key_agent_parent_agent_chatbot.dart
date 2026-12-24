// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformAgentsByOpenaiApiKeyAgentParentAgentChatbot({
  /// Background color for the chatbot button
  final pulumi.Input<String?>? buttonBackgroundColor,

  /// Logo for the chatbot
  final pulumi.Input<String?>? logo,

  /// Name of the chatbot
  final pulumi.Input<String?>? name,

  /// Primary color for the chatbot
  final pulumi.Input<String?>? primaryColor,

  /// Secondary color for the chatbot
  final pulumi.Input<String?>? secondaryColor,

  /// Starting message for the chatbot
  final pulumi.Input<String?>? startingMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buttonBackgroundColor': ?buttonBackgroundColor,
      'logo': ?logo,
      'name': ?name,
      'primaryColor': ?primaryColor,
      'secondaryColor': ?secondaryColor,
      'startingMessage': ?startingMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buttonBackgroundColor: pulumi.decodeOptionalInput(
        map['buttonBackgroundColor'],
        pulumi.decodeString,
      ),
      logo: pulumi.decodeOptionalInput(map['logo'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryColor: pulumi.decodeOptionalInput(
        map['primaryColor'],
        pulumi.decodeString,
      ),
      secondaryColor: pulumi.decodeOptionalInput(
        map['secondaryColor'],
        pulumi.decodeString,
      ),
      startingMessage: pulumi.decodeOptionalInput(
        map['startingMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
