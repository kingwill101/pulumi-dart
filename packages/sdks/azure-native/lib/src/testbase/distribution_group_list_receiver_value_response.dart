// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The user object receiver value.
class const DistributionGroupListReceiverValueResponse({
  /// The list of distribution groups.
  final pulumi.Input<List<String>?>? distributionGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'distributionGroups': ?distributionGroups};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distributionGroups: pulumi.decodeOptionalInput(
        map['distributionGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
