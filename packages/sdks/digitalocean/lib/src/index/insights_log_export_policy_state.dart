// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering InsightsLogExportPolicy resources.
class InsightsLogExportPolicyState {
  /// The time the policy was created.
  final pulumi.Input<String?>? createdAt;
  /// The UUID of the log export destination that receives the logs.
  final pulumi.Input<String?>? destinationUuid;
  /// Whether logs are exported by this policy. Defaults to `true`.
  final pulumi.Input<bool?>? enabled;
  /// The policy's display name. Must be unique within the team.
  final pulumi.Input<String?>? name;
  /// The region whose logs are exported. Changing this forces a new resource.
  final pulumi.Input<String?>? region;
  /// Resource URNs whose logs are exported (for example
  /// `do:droplet:12345`). Empty selects all logs of the team in the region. At most 100 URNs.
  ///
  /// &gt; On update, `resourceUrns` always replaces the stored list. Clearing it selects
  /// all logs in the region.
  final pulumi.Input<List<String>?>? resourceUrns;
  /// The time the policy was last updated.
  final pulumi.Input<String?>? updatedAt;
  /// The UUID of the policy.
  final pulumi.Input<String?>? uuid;

  /// Creates a new [InsightsLogExportPolicyState].
  /// [createdAt] The time the policy was created.
  /// [destinationUuid] The UUID of the log export destination that receives the logs.
  /// [enabled] Whether logs are exported by this policy. Defaults to `true`.
  /// [name] The policy's display name. Must be unique within the team.
  /// [region] The region whose logs are exported. Changing this forces a new resource.
  /// [resourceUrns] Resource URNs whose logs are exported (for example
  /// [updatedAt] The time the policy was last updated.
  /// [uuid] The UUID of the policy.
  const InsightsLogExportPolicyState({
    this.createdAt,
    this.destinationUuid,
    this.enabled,
    this.name,
    this.region,
    this.resourceUrns,
    this.updatedAt,
    this.uuid,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'destinationUuid': ?destinationUuid,
      'enabled': ?enabled,
      'name': ?name,
      'region': ?region,
      'resourceUrns': ?resourceUrns,
      'updatedAt': ?updatedAt,
      'uuid': ?uuid,
    };
  }

  factory InsightsLogExportPolicyState.fromMap(Map<String, dynamic> map) {
    return InsightsLogExportPolicyState(
      createdAt: (() { final guardedValue = map['createdAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      destinationUuid: (() { final guardedValue = map['destinationUuid']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      enabled: (() { final guardedValue = map['enabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      resourceUrns: (() { final guardedValue = map['resourceUrns']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      updatedAt: (() { final guardedValue = map['updatedAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      uuid: (() { final guardedValue = map['uuid']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
