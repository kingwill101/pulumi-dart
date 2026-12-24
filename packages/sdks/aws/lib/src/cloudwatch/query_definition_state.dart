// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering QueryDefinition resources.
class const QueryDefinitionState({
  /// The query definition ARN.
  final pulumi.Input<String?>? arn,

  /// Specific log groups to use with the query.
  final pulumi.Input<List<String>?>? logGroupNames,

  /// The name of the query.
  final pulumi.Input<String?>? name,

  /// The query definition ID.
  final pulumi.Input<String?>? queryDefinitionId,

  /// The query to save. You can read more about CloudWatch Logs Query Syntax in the [documentation](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CWL_QuerySyntax.html).
  final pulumi.Input<String?>? queryString,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'logGroupNames': ?logGroupNames,
      'name': ?name,
      'queryDefinitionId': ?queryDefinitionId,
      'queryString': ?queryString,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      logGroupNames: pulumi.decodeOptionalInput(
        map['logGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      queryDefinitionId: pulumi.decodeOptionalInput(
        map['queryDefinitionId'],
        pulumi.decodeString,
      ),
      queryString: pulumi.decodeOptionalInput(
        map['queryString'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
