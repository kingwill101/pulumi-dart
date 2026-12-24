// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicecatalog_constraint_constraint_args_doc}
/// The set of arguments for Constraint.
/// {@endtemplate}
/// {@macro pulumi_servicecatalog_constraint_constraint_args_doc}
class const ConstraintArgs({
  /// Language code. Valid values: `en` (English), `jp` (Japanese), `zh` (Chinese). Default value is `en`.
  final pulumi.Input<String?>? acceptLanguage,

  /// Description of the constraint.
  final pulumi.Input<String?>? description,

  /// Constraint parameters in JSON format. The syntax depends on the constraint type. See details below.
  required final pulumi.Input<String> parameters,

  /// Portfolio identifier.
  required final pulumi.Input<String> portfolioId,

  /// Product identifier.
  required final pulumi.Input<String> productId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Type of constraint. Valid values are `LAUNCH`, `NOTIFICATION`, `RESOURCE_UPDATE`, `STACKSET`, and `TEMPLATE`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptLanguage': ?acceptLanguage,
      'description': ?description,
      'parameters': parameters,
      'portfolioId': portfolioId,
      'productId': productId,
      'region': ?region,
      'type': type,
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
      parameters: pulumi.decodeInput(map['parameters'], pulumi.decodeString),
      portfolioId: pulumi.decodeInput(map['portfolioId'], pulumi.decodeString),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
