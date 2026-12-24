import 'package:pulumi/pulumi.dart' as pulumi;

class const CosmosDbSettingsResponse({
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
