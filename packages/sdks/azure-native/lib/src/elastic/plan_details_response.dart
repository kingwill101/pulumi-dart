// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Plan details of the monitor resource.
class const PlanDetailsResponse({
  /// Offer ID of the plan
  final pulumi.Input<String?>? offerID,

  /// Plan ID
  final pulumi.Input<String?>? planID,

  /// Plan Name
  final pulumi.Input<String?>? planName,

  /// Publisher ID of the plan
  final pulumi.Input<String?>? publisherID,

  /// Term ID of the plan
  final pulumi.Input<String?>? termID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'offerID': ?offerID,
      'planID': ?planID,
      'planName': ?planName,
      'publisherID': ?publisherID,
      'termID': ?termID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offerID: pulumi.decodeOptionalInput(map['offerID'], pulumi.decodeString),
      planID: pulumi.decodeOptionalInput(map['planID'], pulumi.decodeString),
      planName: pulumi.decodeOptionalInput(
        map['planName'],
        pulumi.decodeString,
      ),
      publisherID: pulumi.decodeOptionalInput(
        map['publisherID'],
        pulumi.decodeString,
      ),
      termID: pulumi.decodeOptionalInput(map['termID'], pulumi.decodeString),
    );
  }
}
