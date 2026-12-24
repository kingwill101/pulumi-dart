// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPatchBaselineSource({
  /// Value of the yum repo configuration.
  required final pulumi.Input<String> configuration,

  /// Name specified to identify the patch source.
  required final pulumi.Input<String> name,

  /// Specific operating system versions a patch repository applies to.
  required final pulumi.Input<List<String>> products,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration': configuration,
      'name': name,
      'products': products,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeInput(
        map['configuration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      products: pulumi.decodeInput(
        map['products'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
