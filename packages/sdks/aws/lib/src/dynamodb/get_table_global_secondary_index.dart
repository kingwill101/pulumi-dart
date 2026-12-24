// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_table_global_secondary_index_key_schema.dart';
import 'get_table_global_secondary_index_on_demand_throughput.dart';
import 'get_table_global_secondary_index_warm_throughput.dart';

class const GetTableGlobalSecondaryIndex({
  required final pulumi.Input<String> hashKey,
  required final pulumi.Input<List<GetTableGlobalSecondaryIndexKeySchema>>
  keySchemas,

  /// Name of the DynamoDB table.
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<String>> nonKeyAttributes,
  required final pulumi.Input<
    List<GetTableGlobalSecondaryIndexOnDemandThroughput>
  >
  onDemandThroughputs,
  required final pulumi.Input<String> projectionType,
  required final pulumi.Input<String> rangeKey,
  required final pulumi.Input<int> readCapacity,
  required final pulumi.Input<List<GetTableGlobalSecondaryIndexWarmThroughput>>
  warmThroughputs,
  required final pulumi.Input<int> writeCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hashKey': hashKey,
      'keySchemas':
          pulumi.Input.mapInputValue<
            List<GetTableGlobalSecondaryIndexKeySchema>,
            List<Map<String, dynamic>>
          >(
            keySchemas,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableGlobalSecondaryIndexKeySchema,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'nonKeyAttributes': nonKeyAttributes,
      'onDemandThroughputs':
          pulumi.Input.mapInputValue<
            List<GetTableGlobalSecondaryIndexOnDemandThroughput>,
            List<Map<String, dynamic>>
          >(
            onDemandThroughputs,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableGlobalSecondaryIndexOnDemandThroughput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'projectionType': projectionType,
      'rangeKey': rangeKey,
      'readCapacity': readCapacity,
      'warmThroughputs':
          pulumi.Input.mapInputValue<
            List<GetTableGlobalSecondaryIndexWarmThroughput>,
            List<Map<String, dynamic>>
          >(
            warmThroughputs,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableGlobalSecondaryIndexWarmThroughput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'writeCapacity': writeCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hashKey: pulumi.decodeInput(map['hashKey'], pulumi.decodeString),
      keySchemas: pulumi.decodeInput(
        map['keySchemas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableGlobalSecondaryIndexKeySchema.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nonKeyAttributes: pulumi.decodeInput(
        map['nonKeyAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      onDemandThroughputs: pulumi.decodeInput(
        map['onDemandThroughputs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableGlobalSecondaryIndexOnDemandThroughput.fromMap,
        ),
      ),
      projectionType: pulumi.decodeInput(
        map['projectionType'],
        pulumi.decodeString,
      ),
      rangeKey: pulumi.decodeInput(map['rangeKey'], pulumi.decodeString),
      readCapacity: pulumi.decodeInput(map['readCapacity'], pulumi.decodeInt),
      warmThroughputs: pulumi.decodeInput(
        map['warmThroughputs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTableGlobalSecondaryIndexWarmThroughput.fromMap,
        ),
      ),
      writeCapacity: pulumi.decodeInput(map['writeCapacity'], pulumi.decodeInt),
    );
  }
}
