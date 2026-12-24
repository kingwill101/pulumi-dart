// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getParametersByPath.
class const GetParametersByPathResult({
  /// List that contains the ARNs of the retrieved parameters.
  final List<String>? arns,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list that contains the names of the retrieved parameters.
  final List<String>? names,
  final String? path,
  final bool? recursive,
  final String? region,

  /// A list that contains the types (`String`, `StringList`, or `SecureString`) of retrieved parameters.
  final List<String>? types,

  /// A list that contains the retrieved parameter values. **Note:** This value is always marked as sensitive in the pulumi preview output, regardless of whether any retrieved parameters are of `SecureString` type. Use the `nonsensitive` function to override the behavior at your own risk and discretion, if you are certain that there are no sensitive values being retrieved.
  final List<String>? values,
  final bool? withDecryption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arns': ?arns,
      'id': ?id,
      'names': ?names,
      'path': ?path,
      'recursive': ?recursive,
      'region': ?region,
      'types': ?types,
      'values': ?values,
      'withDecryption': ?withDecryption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arns: pulumi.decodeOptional(
        map['arns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      recursive: pulumi.decodeOptional(map['recursive'], pulumi.decodeBool),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      types: pulumi.decodeOptional(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      values: pulumi.decodeOptional(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      withDecryption: pulumi.decodeOptional(
        map['withDecryption'],
        pulumi.decodeBool,
      ),
    );
  }
}
