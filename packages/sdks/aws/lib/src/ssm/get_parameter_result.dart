// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getParameter.
class const GetParameterResult({
  /// ARN of the parameter.
  final String? arn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Value of the parameter. **Use caution:** This value is never marked as sensitive.
  final String? insecureValue,

  /// Name of the parameter.
  final String? name,
  final String? region,

  /// Type of the parameter. Valid types are `String`, `StringList` and `SecureString`.
  final String? type,

  /// Value of the parameter. This value is always marked as sensitive in the pulumi preview output, regardless of `type`.
  final String? value,

  /// Version of the parameter.
  final int? version,
  final bool? withDecryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'id': ?id,
      'insecureValue': ?insecureValue,
      'name': ?name,
      'region': ?region,
      'type': ?type,
      'value': ?value,
      'version': ?version,
      'withDecryption': ?withDecryption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      insecureValue: pulumi.decodeOptional(
        map['insecureValue'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
      withDecryption: pulumi.decodeOptional(
        map['withDecryption'],
        pulumi.decodeBool,
      ),
    );
  }
}
