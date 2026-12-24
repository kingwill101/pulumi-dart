// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PreparedStatement resources.
class const PreparedStatementState({
  /// Brief explanation of prepared statement. Maximum length of 1024.
  final pulumi.Input<String?>? description,

  /// The name of the prepared statement. Maximum length of 256.
  final pulumi.Input<String?>? name,

  /// The query string for the prepared statement.
  final pulumi.Input<String?>? queryStatement,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the workgroup to which the prepared statement belongs.
  final pulumi.Input<String?>? workgroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'queryStatement': ?queryStatement,
      'region': ?region,
      'workgroup': ?workgroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      queryStatement: pulumi.decodeOptionalInput(
        map['queryStatement'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      workgroup: pulumi.decodeOptionalInput(
        map['workgroup'],
        pulumi.decodeString,
      ),
    );
  }
}
