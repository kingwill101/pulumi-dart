// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAppIngressTrafficWeight({
  /// The label to apply to the revision as a name prefix for routing traffic.
  required final pulumi.Input<String> label,

  /// This traffic Weight relates to the latest stable Container Revision.
  required final pulumi.Input<bool> latestRevision,

  /// The percentage of traffic which should be sent this revision.
  required final pulumi.Input<int> percentage,

  /// The suffix string to which this `trafficWeight` applies.
  required final pulumi.Input<String> revisionSuffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'label': label,
      'latestRevision': latestRevision,
      'percentage': percentage,
      'revisionSuffix': revisionSuffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      latestRevision: pulumi.decodeInput(
        map['latestRevision'],
        pulumi.decodeBool,
      ),
      percentage: pulumi.decodeInput(map['percentage'], pulumi.decodeInt),
      revisionSuffix: pulumi.decodeInput(
        map['revisionSuffix'],
        pulumi.decodeString,
      ),
    );
  }
}
