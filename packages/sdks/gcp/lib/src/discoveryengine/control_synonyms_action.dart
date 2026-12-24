// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ControlSynonymsAction({
  /// The synonyms to apply to the search results.
  final pulumi.Input<List<String>?>? synonyms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'synonyms': ?synonyms};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      synonyms: pulumi.decodeOptionalInput(
        map['synonyms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
