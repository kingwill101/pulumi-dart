// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering InsightsLogExportPolicy resources.
class const InsightsLogExportPolicyState({
  /// The time the policy was created.
  final pulumi.Input<String?>? createdAt,

  /// The UUID of the log export destination that receives the logs.
  final pulumi.Input<String?>? destinationUuid,

  /// Whether logs are exported by this policy. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The policy's display name. Must be unique within the team.
  final pulumi.Input<String?>? name,

  /// The region whose logs are exported. Changing this forces a new resource.
  final pulumi.Input<String?>? region,

  /// Resource URNs whose logs are exported (for example
  /// `do:droplet:12345`). Empty selects all logs of the team in the region. At most 100 URNs.
  ///
  /// &gt; On update, `resourceUrns` always replaces the stored list. Clearing it selects
  /// all logs in the region.
  final pulumi.Input<List<String>?>? resourceUrns,

  /// The time the policy was last updated.
  final pulumi.Input<String?>? updatedAt,

  /// The UUID of the policy.
  final pulumi.Input<String?>? uuid,
}) {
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

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      destinationUuid: pulumi.decodeOptionalInput(
        map['destinationUuid'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceUrns: pulumi.decodeOptionalInput(
        map['resourceUrns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
