// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_turnstile_widget_filter.dart';

/// Result data returned by getTurnstileWidget.
class const GetTurnstileWidgetResult({
  /// Identifier
  final String? accountId,

  /// If bot*fight*mode is set to `true`, Cloudflare issues computationally
  /// expensive challenges in response to malicious bots (ENT only).
  final bool? botFightMode,

  /// If Turnstile is embedded on a Cloudflare site and the widget should grant challenge clearance,
  /// this setting can determine the clearance level to be set
  /// Available values: "noClearance", "jschallenge", "managed", "interactive".
  final String? clearanceLevel,

  /// When the widget was created.
  final String? createdOn,

  /// Origin that created this widget, recorded at creation time and
  /// immutable afterward. Server-derived from the create request; not
  /// client-settable. Omitted from the response for widgets created
  /// before this field existed.
  /// Available values: "wrangler", "dashboard", "spin", "api", "unknown".
  final String? deployedVia,
  final List<String>? domains,

  /// Return the Ephemeral ID in /siteverify (ENT only).
  final bool? ephemeralId,
  final GetTurnstileWidgetFilter? filter,

  /// Unique identifier for a Turnstile widget.
  final String? id,

  /// Origin of the most recent mutation (create, update, delete, or
  /// secret rotation). Server-derived; not client-settable. Omitted for
  /// widgets last mutated before this field existed.
  /// Available values: "wrangler", "dashboard", "spin", "api", "unknown".
  final String? lastModifiedVia,

  /// Widget Mode
  /// Available values: "non-interactive", "invisible", "managed".
  final String? mode,

  /// When the widget was modified.
  final String? modifiedOn,

  /// Human readable widget name. Not unique. Cloudflare suggests that you
  /// set this to a meaningful string to make it easier to identify your
  /// widget, and where it is used.
  final String? name,

  /// Do not show any Cloudflare branding on the widget (ENT only).
  final bool? offlabel,

  /// Region where this widget can be used. This cannot be changed after creation.
  /// Available values: "world", "china".
  final String? region,

  /// Secret key for this widget.
  final String? secret,

  /// Unique identifier for a Turnstile widget.
  final String? sitekey,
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
      'filter': ?filter?.toMap(),
      'id': ?id,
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
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      botFightMode: pulumi.decodeOptional(
        map['botFightMode'],
        pulumi.decodeBool,
      ),
      clearanceLevel: pulumi.decodeOptional(
        map['clearanceLevel'],
        pulumi.decodeString,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      deployedVia: pulumi.decodeOptional(
        map['deployedVia'],
        pulumi.decodeString,
      ),
      domains: pulumi.decodeOptional(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ephemeralId: pulumi.decodeOptional(map['ephemeralId'], pulumi.decodeBool),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetTurnstileWidgetFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModifiedVia: pulumi.decodeOptional(
        map['lastModifiedVia'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      offlabel: pulumi.decodeOptional(map['offlabel'], pulumi.decodeBool),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      secret: pulumi.decodeOptional(map['secret'], pulumi.decodeString),
      sitekey: pulumi.decodeOptional(map['sitekey'], pulumi.decodeString),
    );
  }
}
