// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainMatchingAutoMergingConsolidation({
  /// A list of matching criteria.
  required final pulumi.Input<List<List<String>>> matchingAttributesLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchingAttributesLists': matchingAttributesLists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchingAttributesLists: pulumi.decodeInput(
        map['matchingAttributesLists'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
    );
  }
}
