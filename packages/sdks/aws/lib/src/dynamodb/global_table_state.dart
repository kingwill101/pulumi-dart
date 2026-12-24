// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'global_table_replica.dart';

/// Input properties used for looking up and filtering GlobalTable resources.
class const GlobalTableState({
  /// The ARN of the DynamoDB Global Table
  final pulumi.Input<String?>? arn,

  /// The name of the global table. Must match underlying DynamoDB Table names in all regions.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Underlying DynamoDB Table. At least 1 replica must be defined. See below.
  final pulumi.Input<List<GlobalTableReplica>?>? replicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'name': ?name,
      'region': ?region,
      'replicas':
          ?pulumi.Input.mapOptionalInputValue<
            List<GlobalTableReplica>,
            List<Map<String, dynamic>>
          >(
            replicas,
            (value) =>
                pulumi.Input.encodeList<
                  GlobalTableReplica,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicas: pulumi.decodeOptionalInput(
        map['replicas'],
        (value) => pulumi.decodeObjectList(value, GlobalTableReplica.fromMap),
      ),
    );
  }
}
