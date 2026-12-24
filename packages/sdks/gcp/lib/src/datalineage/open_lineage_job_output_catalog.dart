// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OpenLineageJobOutputCatalog({
  /// Catalog framework.
  required final pulumi.Input<String> framework,

  /// Catalog entity name.
  required final pulumi.Input<String> name,

  /// Catalog entity type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'framework': framework,
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      framework: pulumi.decodeInput(map['framework'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
