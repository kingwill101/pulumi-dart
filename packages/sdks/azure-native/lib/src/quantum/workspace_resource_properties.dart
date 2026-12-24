// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provider.dart';

/// Properties of a Workspace
class const WorkspaceResourceProperties({
  /// Indicator of enablement of the Quantum workspace Api keys.
  final pulumi.Input<bool?>? apiKeyEnabled,

  /// List of Providers selected for this Workspace
  final pulumi.Input<List<Provider>?>? providers,

  /// ARM Resource Id of the storage account associated with this workspace.
  final pulumi.Input<String?>? storageAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyEnabled': ?apiKeyEnabled,
      'providers':
          ?pulumi.Input.mapOptionalInputValue<
            List<Provider>,
            List<Map<String, dynamic>>
          >(
            providers,
            (value) => pulumi.Input.encodeList<Provider, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'storageAccount': ?storageAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyEnabled: pulumi.decodeOptionalInput(
        map['apiKeyEnabled'],
        pulumi.decodeBool,
      ),
      providers: pulumi.decodeOptionalInput(
        map['providers'],
        (value) => pulumi.decodeObjectList(value, Provider.fromMap),
      ),
      storageAccount: pulumi.decodeOptionalInput(
        map['storageAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
