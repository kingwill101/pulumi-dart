// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RegistryToken resources.
class const RegistryTokenState({
  /// The name of the Container Registry. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? containerRegistryName,

  /// Should the Container Registry token be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Specifies the name of the token. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the Container Registry token. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The ID of the Container Registry Scope Map associated with the token.
  final pulumi.Input<String?>? scopeMapId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRegistryName': ?containerRegistryName,
      'enabled': ?enabled,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'scopeMapId': ?scopeMapId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRegistryName: pulumi.decodeOptionalInput(
        map['containerRegistryName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopeMapId: pulumi.decodeOptionalInput(
        map['scopeMapId'],
        pulumi.decodeString,
      ),
    );
  }
}
