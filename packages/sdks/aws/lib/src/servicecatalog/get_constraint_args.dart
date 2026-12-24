// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicecatalog_get_constraint_get_constraint_args_doc}
/// Arguments for getConstraint.
/// {@endtemplate}
/// {@macro pulumi_servicecatalog_get_constraint_get_constraint_args_doc}
class const GetConstraintArgs({
  /// Language code. Valid values: `en` (English), `jp` (Japanese), `zh` (Chinese). Default value is `en`.
  final pulumi.Input<String?>? acceptLanguage,

  /// Description of the constraint.
  final pulumi.Input<String?>? description,

  /// Constraint identifier.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> id,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptLanguage': ?acceptLanguage,
      'description': ?description,
      'id': id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptLanguage: pulumi.decodeOptionalInput(
        map['acceptLanguage'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
