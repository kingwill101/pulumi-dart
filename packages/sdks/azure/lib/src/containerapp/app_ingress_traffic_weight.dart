// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppIngressTrafficWeight({
  /// The label to apply to the revision as a name prefix for routing traffic.
  final pulumi.Input<String?>? label,

  /// This traffic Weight applies to the latest stable Container Revision. At most only one `trafficWeight` block can have the `latestRevision` set to `true`.
  final pulumi.Input<bool?>? latestRevision,

  /// The percentage of traffic which should be sent this revision.
  ///
  /// &gt; **Note:** The cumulative values for `weight` must equal 100 exactly and explicitly, no default weights are assumed.
  required final pulumi.Input<int> percentage,

  /// The suffix string to which this `trafficWeight` applies.
  ///
  /// &gt; **Note:** If `latestRevision` is `false`, the `revisionSuffix` shall be specified.
  final pulumi.Input<String?>? revisionSuffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'label': ?label,
      'latestRevision': ?latestRevision,
      'percentage': percentage,
      'revisionSuffix': ?revisionSuffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      latestRevision: pulumi.decodeOptionalInput(
        map['latestRevision'],
        pulumi.decodeBool,
      ),
      percentage: pulumi.decodeInput(map['percentage'], pulumi.decodeInt),
      revisionSuffix: pulumi.decodeOptionalInput(
        map['revisionSuffix'],
        pulumi.decodeString,
      ),
    );
  }
}
