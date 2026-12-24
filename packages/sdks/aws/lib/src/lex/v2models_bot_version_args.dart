// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_bot_version_locale_specification.dart';
import 'v2models_bot_version_timeouts.dart';

/// {@template pulumi_lex_v2models_bot_version_v2models_bot_version_args_doc}
/// The set of arguments for V2modelsBotVersion.
/// {@endtemplate}
/// {@macro pulumi_lex_v2models_bot_version_v2models_bot_version_args_doc}
class const V2modelsBotVersionArgs({
  /// Idientifier of the bot to create the version for.
  required final pulumi.Input<String> botId,

  /// Version number assigned to the version.
  final pulumi.Input<String?>? botVersion,

  /// A description of the version. Use the description to help identify the version in lists.
  /// * `sourceBotVersion` - (Required) The version of a bot used for a bot locale. Valid values: `DRAFT`, a numeric version.
  final pulumi.Input<String?>? description,

  /// Specifies the locales that Amazon Lex adds to this version. You can choose the draft version or any other previously published version for each locale. When you specify a source version, the locale data is copied from the source version to the new version.
  required final pulumi.Input<
    Map<String, V2modelsBotVersionLocaleSpecification>
  >
  localeSpecification,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<V2modelsBotVersionTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botId': botId,
      'botVersion': ?botVersion,
      'description': ?description,
      'localeSpecification':
          pulumi.Input.mapInputValue<
            Map<String, V2modelsBotVersionLocaleSpecification>,
            Map<String, Map<String, dynamic>>
          >(
            localeSpecification,
            (value) =>
                pulumi.Input.encodeMapValues<
                  V2modelsBotVersionLocaleSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsBotVersionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botId: pulumi.decodeInput(map['botId'], pulumi.decodeString),
      botVersion: pulumi.decodeOptionalInput(
        map['botVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      localeSpecification: pulumi.decodeInput(
        map['localeSpecification'],
        (value) => pulumi.decodeObjectMap(
          value,
          V2modelsBotVersionLocaleSpecification.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        V2modelsBotVersionTimeouts.fromMap,
      ),
    );
  }
}
