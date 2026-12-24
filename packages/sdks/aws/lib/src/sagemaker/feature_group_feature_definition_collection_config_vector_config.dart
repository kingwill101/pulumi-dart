// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeatureGroupFeatureDefinitionCollectionConfigVectorConfig({
  final pulumi.Input<int?>? dimension,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dimension': ?dimension};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimension: pulumi.decodeOptionalInput(map['dimension'], pulumi.decodeInt),
    );
  }
}
