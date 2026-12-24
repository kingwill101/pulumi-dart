// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IndexCapacityUnits({
  /// Amount of extra query capacity for an index and GetQuerySuggestions capacity. For more information, refer to [QueryCapacityUnits](https://docs.aws.amazon.com/kendra/latest/dg/API_CapacityUnitsConfiguration.html#Kendra-Type-CapacityUnitsConfiguration-QueryCapacityUnits).
  final pulumi.Input<int?>? queryCapacityUnits,

  /// Amount of extra storage capacity for an index. A single capacity unit provides 30 GB of storage space or 100,000 documents, whichever is reached first. Minimum value of 0.
  final pulumi.Input<int?>? storageCapacityUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryCapacityUnits': ?queryCapacityUnits,
      'storageCapacityUnits': ?storageCapacityUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryCapacityUnits: pulumi.decodeOptionalInput(
        map['queryCapacityUnits'],
        pulumi.decodeInt,
      ),
      storageCapacityUnits: pulumi.decodeOptionalInput(
        map['storageCapacityUnits'],
        pulumi.decodeInt,
      ),
    );
  }
}
