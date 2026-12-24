// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TurnstileWidget resources.
class const TurnstileWidgetState({
  /// Identifier
  final pulumi.Input<String?>? accountId,

  /// If bot*fight*mode is set to `true`, Cloudflare issues computationally
  /// expensive challenges in response to malicious bots (ENT only).
  final pulumi.Input<bool?>? botFightMode,

  /// If Turnstile is embedded on a Cloudflare site and the widget should grant challenge clearance,
  /// this setting can determine the clearance level to be set
  /// Available values: "noClearance", "jschallenge", "managed", "interactive".
  final pulumi.Input<String?>? clearanceLevel,

  /// When the widget was created.
  final pulumi.Input<String?>? createdOn,

  /// Origin that created this widget, recorded at creation time and
  /// immutable afterward. Server-derived from the create request; not
  /// client-settable. Omitted from the response for widgets created
  /// before this field existed.
  /// Available values: "wrangler", "dashboard", "spin", "api", "unknown".
  final pulumi.Input<String?>? deployedVia,
  final pulumi.Input<List<String>?>? domains,

  /// Return the Ephemeral ID in /siteverify (ENT only).
  final pulumi.Input<bool?>? ephemeralId,

  /// Origin of the most recent mutation (create, update, delete, or
  /// secret rotation). Server-derived; not client-settable. Omitted for
  /// widgets last mutated before this field existed.
  /// Available values: "wrangler", "dashboard", "spin", "api", "unknown".
  final pulumi.Input<String?>? lastModifiedVia,

  /// Widget Mode
  /// Available values: "non-interactive", "invisible", "managed".
  final pulumi.Input<String?>? mode,

  /// When the widget was modified.
  final pulumi.Input<String?>? modifiedOn,

  /// Human readable widget name. Not unique. Cloudflare suggests that you
  /// set this to a meaningful string to make it easier to identify your
  /// widget, and where it is used.
  final pulumi.Input<String?>? name,

  /// Do not show any Cloudflare branding on the widget (ENT only).
  final pulumi.Input<bool?>? offlabel,

  /// Region where this widget can be used. This cannot be changed after creation.
  /// Available values: "world", "china".
  final pulumi.Input<String?>? region,

  /// Secret key for this widget.
  final pulumi.Input<String?>? secret,

  /// Widget item identifier tag.
  final pulumi.Input<String?>? sitekey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'botFightMode': ?botFightMode,
      'clearanceLevel': ?clearanceLevel,
      'createdOn': ?createdOn,
      'deployedVia': ?deployedVia,
      'domains': ?domains,
      'ephemeralId': ?ephemeralId,
      'lastModifiedVia': ?lastModifiedVia,
      'mode': ?mode,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'offlabel': ?offlabel,
      'region': ?region,
      'secret': ?secret,
      'sitekey': ?sitekey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      botFightMode: pulumi.decodeOptionalInput(
        map['botFightMode'],
        pulumi.decodeBool,
      ),
      clearanceLevel: pulumi.decodeOptionalInput(
        map['clearanceLevel'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      deployedVia: pulumi.decodeOptionalInput(
        map['deployedVia'],
        pulumi.decodeString,
      ),
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ephemeralId: pulumi.decodeOptionalInput(
        map['ephemeralId'],
        pulumi.decodeBool,
      ),
      lastModifiedVia: pulumi.decodeOptionalInput(
        map['lastModifiedVia'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      offlabel: pulumi.decodeOptionalInput(map['offlabel'], pulumi.decodeBool),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
      sitekey: pulumi.decodeOptionalInput(map['sitekey'], pulumi.decodeString),
    );
  }
}
