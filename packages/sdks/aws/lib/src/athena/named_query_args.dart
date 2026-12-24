// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_athena_named_query_named_query_args_doc}
/// The set of arguments for NamedQuery.
/// {@endtemplate}
/// {@macro pulumi_athena_named_query_named_query_args_doc}
class const NamedQueryArgs({
  /// Database to which the query belongs.
  required final pulumi.Input<String> database,

  /// Brief explanation of the query. Maximum length of 1024.
  final pulumi.Input<String?>? description,

  /// Plain language name for the query. Maximum length of 128.
  final pulumi.Input<String?>? name,

  /// Text of the query itself. In other words, all query statements. Maximum length of 262144.
  required final pulumi.Input<String> query,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Workgroup to which the query belongs. Defaults to `primary`
  final pulumi.Input<String?>? workgroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'description': ?description,
      'name': ?name,
      'query': query,
      'region': ?region,
      'workgroup': ?workgroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      workgroup: pulumi.decodeOptionalInput(
        map['workgroup'],
        pulumi.decodeString,
      ),
    );
  }
}
