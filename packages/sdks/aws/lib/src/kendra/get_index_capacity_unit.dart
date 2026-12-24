// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetIndexCapacityUnit({
  /// Amount of extra query capacity for an index and GetQuerySuggestions capacity. For more information, refer to [QueryCapacityUnits](https://docs.aws.amazon.com/kendra/latest/APIReference/API_CapacityUnitsConfiguration.html#Kendra-Type-CapacityUnitsConfiguration-QueryCapacityUnits).
  required final pulumi.Input<int> queryCapacityUnits,

  /// Amount of extra storage capacity for an index. A single capacity unit provides 30 GB of storage space or 100,000 documents, whichever is reached first. Minimum value of 0.
  required final pulumi.Input<int> storageCapacityUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryCapacityUnits': queryCapacityUnits,
      'storageCapacityUnits': storageCapacityUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryCapacityUnits: pulumi.decodeInput(
        map['queryCapacityUnits'],
        pulumi.decodeInt,
      ),
      storageCapacityUnits: pulumi.decodeInput(
        map['storageCapacityUnits'],
        pulumi.decodeInt,
      ),
    );
  }
}
