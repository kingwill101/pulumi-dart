// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRulesetsRuleset({
  /// An informative description of the ruleset.
  required final pulumi.Input<String> description,

  /// The unique ID of the ruleset.
  required final pulumi.Input<String> id,

  /// The kind of the ruleset.
  /// Available values: "managed", "custom", "root", "zone".
  required final pulumi.Input<String> kind,

  /// The timestamp of when the ruleset was last modified.
  required final pulumi.Input<String> lastUpdated,

  /// The human-readable name of the ruleset.
  required final pulumi.Input<String> name,

  /// The phase of the ruleset.
  /// Available values: "ddos*l4", "ddos*l7", "http*config*settings", "http*custom*errors", "http*log*custom*fields", "http*ratelimit", "http*request*cache*settings", "http*request*dynamic*redirect", "http*request*firewall*custom", "http*request*firewall*managed", "http*request*late*transform", "http*request*origin", "http*request*redirect", "http*request*sanitize", "http*request*sbfm", "http*request*transform", "http*response*compression", "http*response*firewall*managed", "http*response*headers*transform", "magic*transit", "magic*transit*ids*managed", "magic*transit*managed", "magic*transit_ratelimit".
  required final pulumi.Input<String> phase,

  /// The version of the ruleset.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'id': id,
      'kind': kind,
      'lastUpdated': lastUpdated,
      'name': name,
      'phase': phase,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      lastUpdated: pulumi.decodeInput(map['lastUpdated'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      phase: pulumi.decodeInput(map['phase'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
