// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents anomaly timeline item.
class const AnomalyTimelineItemResponse({
  /// The anomaly azure resource id.
  required final pulumi.Input<String> azureResourceId,

  /// The anomaly description.
  final pulumi.Input<String?>? description,

  /// The anomaly name.
  required final pulumi.Input<String> displayName,

  /// The anomaly end time.
  required final pulumi.Input<String> endTimeUtc,

  /// The intent of the anomaly.
  final pulumi.Input<String?>? intent,

  /// The entity query kind
  /// Expected value is 'Anomaly'.
  required final pulumi.Input<String> kind,

  /// The anomaly product name.
  final pulumi.Input<String?>? productName,

  /// The reasons that cause the anomaly.
  final pulumi.Input<List<String>?>? reasons,

  /// The anomaly start time.
  required final pulumi.Input<String> startTimeUtc,

  /// The techniques of the anomaly.
  final pulumi.Input<List<String>?>? techniques,

  /// The anomaly generated time.
  required final pulumi.Input<String> timeGenerated,

  /// The name of the anomaly vendor.
  final pulumi.Input<String?>? vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureResourceId': azureResourceId,
      'description': ?description,
      'displayName': displayName,
      'endTimeUtc': endTimeUtc,
      'intent': ?intent,
      'kind': kind,
      'productName': ?productName,
      'reasons': ?reasons,
      'startTimeUtc': startTimeUtc,
      'techniques': ?techniques,
      'timeGenerated': timeGenerated,
      'vendor': ?vendor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureResourceId: pulumi.decodeInput(
        map['azureResourceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      endTimeUtc: pulumi.decodeInput(map['endTimeUtc'], pulumi.decodeString),
      intent: pulumi.decodeOptionalInput(map['intent'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      productName: pulumi.decodeOptionalInput(
        map['productName'],
        pulumi.decodeString,
      ),
      reasons: pulumi.decodeOptionalInput(
        map['reasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      startTimeUtc: pulumi.decodeInput(
        map['startTimeUtc'],
        pulumi.decodeString,
      ),
      techniques: pulumi.decodeOptionalInput(
        map['techniques'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeGenerated: pulumi.decodeInput(
        map['timeGenerated'],
        pulumi.decodeString,
      ),
      vendor: pulumi.decodeOptionalInput(map['vendor'], pulumi.decodeString),
    );
  }
}
