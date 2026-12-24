// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alias_context_kind_containeranalysis_v1beta1.dart';

/// An alias to a repo revision.
class const AliasContextContaineranalysisV1beta1({
  /// The alias kind.
  final pulumi.Input<AliasContextKindContaineranalysisV1beta1?>? kind,

  /// The alias name.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind':
          ?pulumi.Input.mapOptionalInputValue<
            AliasContextKindContaineranalysisV1beta1,
            String
          >(kind, (value) => value.wireValue),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeEnumOptionalInput(
        map['kind'],
        AliasContextKindContaineranalysisV1beta1.fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
