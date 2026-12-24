// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_athena_get_named_query_get_named_query_args_doc}
/// Arguments for getNamedQuery.
/// {@endtemplate}
/// {@macro pulumi_athena_get_named_query_get_named_query_args_doc}
class const GetNamedQueryArgs({
  /// The plain language name for the query. Maximum length of 128.
  required final pulumi.Input<String> name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The workgroup to which the query belongs. Defaults to `primary`.
  final pulumi.Input<String?>? workgroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'region': ?region,
      'workgroup': ?workgroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      workgroup: pulumi.decodeOptionalInput(
        map['workgroup'],
        pulumi.decodeString,
      ),
    );
  }
}
