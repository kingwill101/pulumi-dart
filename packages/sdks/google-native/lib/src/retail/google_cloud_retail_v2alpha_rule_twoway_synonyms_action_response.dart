// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Creates a set of terms that will be treated as synonyms of each other. Example: synonyms of "sneakers" and "shoes": * "sneakers" will use a synonym of "shoes". * "shoes" will use a synonym of "sneakers".
class const GoogleCloudRetailV2alphaRuleTwowaySynonymsActionResponse({
  /// Defines a set of synonyms. Can specify up to 100 synonyms. Must specify at least 2 synonyms.
  required final pulumi.Input<List<String>> synonyms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'synonyms': synonyms};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      synonyms: pulumi.decodeInput(
        map['synonyms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
