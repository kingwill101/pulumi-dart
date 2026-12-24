// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_turnstile_widget_turnstile_widget_args_doc}
/// The set of arguments for TurnstileWidget.
/// {@endtemplate}
/// {@macro pulumi_index_turnstile_widget_turnstile_widget_args_doc}
class const TurnstileWidgetArgs({
  /// Identifier
  required final pulumi.Input<String> accountId,

  /// If bot*fight*mode is set to `true`, Cloudflare issues computationally
  /// expensive challenges in response to malicious bots (ENT only).
  final pulumi.Input<bool?>? botFightMode,

  /// If Turnstile is embedded on a Cloudflare site and the widget should grant challenge clearance,
  /// this setting can determine the clearance level to be set
  /// Available values: "noClearance", "jschallenge", "managed", "interactive".
  final pulumi.Input<String?>? clearanceLevel,
  required final pulumi.Input<List<String>> domains,

  /// Return the Ephemeral ID in /siteverify (ENT only).
  final pulumi.Input<bool?>? ephemeralId,

  /// Widget Mode
  /// Available values: "non-interactive", "invisible", "managed".
  required final pulumi.Input<String> mode,

  /// Human readable widget name. Not unique. Cloudflare suggests that you
  /// set this to a meaningful string to make it easier to identify your
  /// widget, and where it is used.
  required final pulumi.Input<String> name,

  /// Do not show any Cloudflare branding on the widget (ENT only).
  final pulumi.Input<bool?>? offlabel,

  /// Region where this widget can be used. This cannot be changed after creation.
  /// Available values: "world", "china".
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'botFightMode': ?botFightMode,
      'clearanceLevel': ?clearanceLevel,
      'domains': domains,
      'ephemeralId': ?ephemeralId,
      'mode': mode,
      'name': name,
      'offlabel': ?offlabel,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      botFightMode: pulumi.decodeOptionalInput(
        map['botFightMode'],
        pulumi.decodeBool,
      ),
      clearanceLevel: pulumi.decodeOptionalInput(
        map['clearanceLevel'],
        pulumi.decodeString,
      ),
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ephemeralId: pulumi.decodeOptionalInput(
        map['ephemeralId'],
        pulumi.decodeBool,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      offlabel: pulumi.decodeOptionalInput(map['offlabel'], pulumi.decodeBool),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
