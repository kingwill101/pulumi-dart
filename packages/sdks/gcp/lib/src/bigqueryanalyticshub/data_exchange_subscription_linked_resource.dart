// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataExchangeSubscriptionLinkedResource({
  /// (Output)
  /// Output only. Name of the linked dataset, e.g. projects/subscriberproject/datasets/linkedDataset
  final pulumi.Input<String?>? linkedDataset,

  /// (Output)
  /// Output only. Listing for which linked resource is created.
  final pulumi.Input<String?>? listing,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedDataset': ?linkedDataset,
      'listing': ?listing,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedDataset: pulumi.decodeOptionalInput(
        map['linkedDataset'],
        pulumi.decodeString,
      ),
      listing: pulumi.decodeOptionalInput(map['listing'], pulumi.decodeString),
    );
  }
}
