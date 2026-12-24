// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IndexingConfigurationThingIndexingConfigurationFilter({
  /// List of shadow names that you select to index.
  final pulumi.Input<List<String>?>? namedShadowNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namedShadowNames': ?namedShadowNames};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namedShadowNames: pulumi.decodeOptionalInput(
        map['namedShadowNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
