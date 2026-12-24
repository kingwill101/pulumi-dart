// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTurnstileWidgetsResult({
  /// If bot*fight*mode is set to `true`, Cloudflare issues computationally
  /// expensive challenges in response to malicious bots (ENT only).
  required final pulumi.Input<bool> botFightMode,

  /// If Turnstile is embedded on a Cloudflare site and the widget should grant challenge clearance,
  /// this setting can determine the clearance level to be set
  /// Available values: "noClearance", "jschallenge", "managed", "interactive".
  required final pulumi.Input<String> clearanceLevel,

  /// When the widget was created.
  required final pulumi.Input<String> createdOn,

  /// Origin that created this widget, recorded at creation time and
  /// immutable afterward. Server-derived from the create request; not
  /// client-settable. Omitted from the response for widgets created
  /// before this field existed.
  /// Available values: "wrangler", "dashboard", "spin", "api", "unknown".
  required final pulumi.Input<String> deployedVia,
  required final pulumi.Input<List<String>> domains,

  /// Return the Ephemeral ID in /siteverify (ENT only).
  required final pulumi.Input<bool> ephemeralId,

  /// Unique identifier for a Turnstile widget.
  required final pulumi.Input<String> id,

  /// Origin of the most recent mutation (create, update, delete, or
  /// secret rotation). Server-derived; not client-settable. Omitted for
  /// widgets last mutated before this field existed.
  /// Available values: "wrangler", "dashboard", "spin", "api", "unknown".
  required final pulumi.Input<String> lastModifiedVia,

  /// Widget Mode
  /// Available values: "non-interactive", "invisible", "managed".
  required final pulumi.Input<String> mode,

  /// When the widget was modified.
  required final pulumi.Input<String> modifiedOn,

  /// Human readable widget name. Not unique. Cloudflare suggests that you
  /// set this to a meaningful string to make it easier to identify your
  /// widget, and where it is used.
  required final pulumi.Input<String> name,

  /// Do not show any Cloudflare branding on the widget (ENT only).
  required final pulumi.Input<bool> offlabel,

  /// Region where this widget can be used. This cannot be changed after creation.
  /// Available values: "world", "china".
  required final pulumi.Input<String> region,

  /// Unique identifier for a Turnstile widget.
  required final pulumi.Input<String> sitekey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botFightMode': botFightMode,
      'clearanceLevel': clearanceLevel,
      'createdOn': createdOn,
      'deployedVia': deployedVia,
      'domains': domains,
      'ephemeralId': ephemeralId,
      'id': id,
      'lastModifiedVia': lastModifiedVia,
      'mode': mode,
      'modifiedOn': modifiedOn,
      'name': name,
      'offlabel': offlabel,
      'region': region,
      'sitekey': sitekey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botFightMode: pulumi.decodeInput(map['botFightMode'], pulumi.decodeBool),
      clearanceLevel: pulumi.decodeInput(
        map['clearanceLevel'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      deployedVia: pulumi.decodeInput(map['deployedVia'], pulumi.decodeString),
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ephemeralId: pulumi.decodeInput(map['ephemeralId'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastModifiedVia: pulumi.decodeInput(
        map['lastModifiedVia'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      offlabel: pulumi.decodeInput(map['offlabel'], pulumi.decodeBool),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      sitekey: pulumi.decodeInput(map['sitekey'], pulumi.decodeString),
    );
  }
}
