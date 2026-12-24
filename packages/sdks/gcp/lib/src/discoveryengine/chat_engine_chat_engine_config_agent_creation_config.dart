// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChatEngineChatEngineConfigAgentCreationConfig({
  /// Name of the company, organization or other entity that the agent represents. Used for knowledge connector LLM prompt and for knowledge search.
  final pulumi.Input<String?>? business,

  /// The default language of the agent as a language tag. See [Language Support](https://cloud.google.com/dialogflow/docs/reference/language) for a list of the currently supported language codes.
  required final pulumi.Input<String> defaultLanguageCode,

  /// Agent location for Agent creation, currently supported values: global/us/eu, it needs to be the same region as the Chat Engine.
  final pulumi.Input<String?>? location,

  /// The time zone of the agent from the [time zone database](https://www.iana.org/time-zones), e.g., America/New_York, Europe/Paris.
  required final pulumi.Input<String> timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'business': ?business,
      'defaultLanguageCode': defaultLanguageCode,
      'location': ?location,
      'timeZone': timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      business: pulumi.decodeOptionalInput(
        map['business'],
        pulumi.decodeString,
      ),
      defaultLanguageCode: pulumi.decodeInput(
        map['defaultLanguageCode'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
    );
  }
}
