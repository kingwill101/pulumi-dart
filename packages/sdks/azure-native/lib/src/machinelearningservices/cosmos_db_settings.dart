// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CosmosDbSettings({
  final pulumi.Input<int?>? collectionsThroughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'collectionsThroughput': ?collectionsThroughput};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionsThroughput: pulumi.decodeOptionalInput(
        map['collectionsThroughput'],
        pulumi.decodeInt,
      ),
    );
  }
}
