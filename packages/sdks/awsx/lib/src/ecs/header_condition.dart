// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HeaderCondition({
  /// The name of the HTTP request header to match, such as "X-Deployment". Header names are matched
  /// case-insensitively
  required final pulumi.Input<String> name,

  /// Regular-expression matching. Conflicts with `values`
  final pulumi.Input<List<String>?>? regexValues,

  /// AWS value matching, including supported wildcards. Conflicts with `regexValues`
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'regexValues': ?regexValues,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      regexValues: pulumi.decodeOptionalInput(
        map['regexValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
