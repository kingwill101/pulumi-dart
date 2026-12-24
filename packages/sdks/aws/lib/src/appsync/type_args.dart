// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appsync_type_type_args_doc}
/// The set of arguments for Type.
/// {@endtemplate}
/// {@macro pulumi_appsync_type_type_args_doc}
class const TypeArgs({
  /// GraphQL API ID.
  required final pulumi.Input<String> apiId,

  /// Type definition.
  required final pulumi.Input<String> definition,

  /// Type format: `SDL` or `JSON`.
  required final pulumi.Input<String> format,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'definition': definition,
      'format': format,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      definition: pulumi.decodeInput(map['definition'], pulumi.decodeString),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
