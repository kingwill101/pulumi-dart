// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// TrafficTarget holds a single entry of the routing table for a Route.
class const TrafficTarget({
  /// [Deprecated] Not supported in Cloud Run. It must be empty.
  final pulumi.Input<String?>? configurationName,

  /// Uses the "status.latestReadyRevisionName" of the Service to determine the traffic target. When it changes, traffic will automatically migrate from the prior "latest ready" revision to the new one. This field must be false if RevisionName is set. This field defaults to true otherwise. If the field is set to true on Status, this means that the Revision was resolved from the Service's latest ready revision.
  final pulumi.Input<bool?>? latestRevision,

  /// Percent specifies percent of the traffic to this Revision or Configuration. This defaults to zero if unspecified.
  final pulumi.Input<int?>? percent,

  /// Points this traffic target to a specific Revision. This field is mutually exclusive with latest_revision.
  final pulumi.Input<String?>? revisionName,

  /// Tag is used to expose a dedicated url for referencing this target exclusively.
  final pulumi.Input<String?>? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationName': ?configurationName,
      'latestRevision': ?latestRevision,
      'percent': ?percent,
      'revisionName': ?revisionName,
      'tag': ?tag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationName: pulumi.decodeOptionalInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      latestRevision: pulumi.decodeOptionalInput(
        map['latestRevision'],
        pulumi.decodeBool,
      ),
      percent: pulumi.decodeOptionalInput(map['percent'], pulumi.decodeInt),
      revisionName: pulumi.decodeOptionalInput(
        map['revisionName'],
        pulumi.decodeString,
      ),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
    );
  }
}
