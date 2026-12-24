// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlexibleAppVersionDeploymentFile({
  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> name,

  /// SHA1 checksum of the file
  final pulumi.Input<String?>? sha1Sum,

  /// Source URL
  required final pulumi.Input<String> sourceUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'sha1Sum': ?sha1Sum,
      'sourceUrl': sourceUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sha1Sum: pulumi.decodeOptionalInput(map['sha1Sum'], pulumi.decodeString),
      sourceUrl: pulumi.decodeInput(map['sourceUrl'], pulumi.decodeString),
    );
  }
}
