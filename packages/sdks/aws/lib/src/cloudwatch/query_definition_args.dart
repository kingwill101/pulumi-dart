// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudwatch_query_definition_query_definition_args_doc}
/// The set of arguments for QueryDefinition.
/// {@endtemplate}
/// {@macro pulumi_cloudwatch_query_definition_query_definition_args_doc}
class const QueryDefinitionArgs({
  /// Specific log groups to use with the query.
  final pulumi.Input<List<String>?>? logGroupNames,

  /// The name of the query.
  final pulumi.Input<String?>? name,

  /// The query to save. You can read more about CloudWatch Logs Query Syntax in the [documentation](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CWL_QuerySyntax.html).
  required final pulumi.Input<String> queryString,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logGroupNames': ?logGroupNames,
      'name': ?name,
      'queryString': queryString,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroupNames: pulumi.decodeOptionalInput(
        map['logGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      queryString: pulumi.decodeInput(map['queryString'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
