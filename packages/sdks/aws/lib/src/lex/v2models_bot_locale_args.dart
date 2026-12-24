// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_bot_locale_timeouts.dart';
import 'v2models_bot_locale_voice_settings.dart';

/// {@template pulumi_lex_v2models_bot_locale_v2models_bot_locale_args_doc}
/// The set of arguments for V2modelsBotLocale.
/// {@endtemplate}
/// {@macro pulumi_lex_v2models_bot_locale_v2models_bot_locale_args_doc}
class const V2modelsBotLocaleArgs({
  /// Identifier of the bot to create the locale for.
  required final pulumi.Input<String> botId,

  /// Version of the bot to create the locale for. This can only be the draft version of the bot.
  required final pulumi.Input<String> botVersion,

  /// Description of the bot locale. Use this to help identify the bot locale in lists.
  final pulumi.Input<String?>? description,

  /// Identifier of the language and locale that the bot will be used in. The string must match one of the supported locales. All of the intents, slot types, and slots used in the bot must have the same locale. For more information, see Supported languages (https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html)
  required final pulumi.Input<String> localeId,

  /// Determines the threshold where Amazon Lex will insert the AMAZON.FallbackIntent, AMAZON.KendraSearchIntent, or both when returning alternative intents.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<double> nLuIntentConfidenceThreshold,

  /// Specified locale name.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<V2modelsBotLocaleTimeouts?>? timeouts,

  /// Amazon Polly voice ID that Amazon Lex uses for voice interaction with the user. See `voiceSettings`.
  final pulumi.Input<V2modelsBotLocaleVoiceSettings?>? voiceSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botId': botId,
      'botVersion': botVersion,
      'description': ?description,
      'localeId': localeId,
      'nLuIntentConfidenceThreshold': nLuIntentConfidenceThreshold,
      'name': ?name,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsBotLocaleTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'voiceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsBotLocaleVoiceSettings,
            Map<String, dynamic>
          >(voiceSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botId: pulumi.decodeInput(map['botId'], pulumi.decodeString),
      botVersion: pulumi.decodeInput(map['botVersion'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      localeId: pulumi.decodeInput(map['localeId'], pulumi.decodeString),
      nLuIntentConfidenceThreshold: pulumi.decodeInput(
        map['nLuIntentConfidenceThreshold'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        V2modelsBotLocaleTimeouts.fromMap,
      ),
      voiceSettings: pulumi.decodeOptionalObjectInput(
        map['voiceSettings'],
        V2modelsBotLocaleVoiceSettings.fromMap,
      ),
    );
  }
}
