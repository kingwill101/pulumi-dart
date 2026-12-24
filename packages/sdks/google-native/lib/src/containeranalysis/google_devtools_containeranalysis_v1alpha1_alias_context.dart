// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_containeranalysis_v1alpha1_alias_context_kind.dart';

/// An alias to a repo revision.
class const GoogleDevtoolsContaineranalysisV1alpha1AliasContext({
  /// The alias kind.
  final pulumi.Input<GoogleDevtoolsContaineranalysisV1alpha1AliasContextKind?>?
  kind,

  /// The alias name.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsContaineranalysisV1alpha1AliasContextKind,
            String
          >(kind, (value) => value.wireValue),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeEnumOptionalInput(
        map['kind'],
        GoogleDevtoolsContaineranalysisV1alpha1AliasContextKind.fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
