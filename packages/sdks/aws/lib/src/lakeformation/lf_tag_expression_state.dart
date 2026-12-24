// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lf_tag_expression_expression.dart';

/// Input properties used for looking up and filtering LfTagExpression resources.
class const LfTagExpressionState({
  /// ID of the Data Catalog. Defaults to the account ID if not specified.
  final pulumi.Input<String?>? catalogId,

  /// Description of the LF-Tag Expression.
  final pulumi.Input<String?>? description,

  /// A list of LF-Tag conditions (key-value pairs). See expression for more details.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<LfTagExpressionExpression>?>? expressions,

  /// Name of the LF-Tag Expression.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'description': ?description,
      'expressions':
          ?pulumi.Input.mapOptionalInputValue<
            List<LfTagExpressionExpression>,
            List<Map<String, dynamic>>
          >(
            expressions,
            (value) =>
                pulumi.Input.encodeList<
                  LfTagExpressionExpression,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expressions: pulumi.decodeOptionalInput(
        map['expressions'],
        (value) =>
            pulumi.decodeObjectList(value, LfTagExpressionExpression.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
