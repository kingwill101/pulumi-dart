// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input or output argument of a function or stored procedure.
class const GoogleCloudDatacatalogV1RoutineSpecArgumentResponse({
  /// Specifies whether the argument is input or output.
  required final pulumi.Input<String> mode,

  /// The name of the argument. A return argument of a function might not have a name.
  required final pulumi.Input<String> name,

  /// Type of the argument. The exact value depends on the source system and the language.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': mode, 'name': name, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
