// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alias_context_kind.dart';

/// An alias to a repo revision.
class const AliasContext({
  /// The alias kind.
  final pulumi.Input<AliasContextKind?>? kind,

  /// The alias name.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?pulumi.Input.mapOptionalInputValue<AliasContextKind, String>(
        kind,
        (value) => value.wireValue,
      ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeEnumOptionalInput(
        map['kind'],
        AliasContextKind.fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
