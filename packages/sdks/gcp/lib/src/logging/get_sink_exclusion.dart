// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSinkExclusion({
  /// A description of this exclusion.
  required final pulumi.Input<String> description,

  /// Whether this exclusion is disabled and it does not exclude any log entries.
  required final pulumi.Input<bool> disabled,

  /// An advanced logs filter that matches the log entries to be excluded.
  required final pulumi.Input<String> filter,

  /// A client-assigned identifier, such as `load-balancer-exclusion`.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'disabled': disabled,
      'filter': filter,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
