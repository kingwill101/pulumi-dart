// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provider_response.dart';

/// Properties of a Workspace
class const WorkspaceResourcePropertiesResponse({
  /// Indicator of enablement of the Quantum workspace Api keys.
  final pulumi.Input<bool?>? apiKeyEnabled,

  /// The URI of the workspace endpoint.
  required final pulumi.Input<String> endpointUri,

  /// List of Providers selected for this Workspace
  final pulumi.Input<List<ProviderResponse>?>? providers,

  /// Provisioning status field
  required final pulumi.Input<String> provisioningState,

  /// ARM Resource Id of the storage account associated with this workspace.
  final pulumi.Input<String?>? storageAccount,

  /// Whether the current workspace is ready to accept Jobs.
  required final pulumi.Input<String> usable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyEnabled': ?apiKeyEnabled,
      'endpointUri': endpointUri,
      'providers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProviderResponse>,
            List<Map<String, dynamic>>
          >(
            providers,
            (value) =>
                pulumi.Input.encodeList<ProviderResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'provisioningState': provisioningState,
      'storageAccount': ?storageAccount,
      'usable': usable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyEnabled: pulumi.decodeOptionalInput(
        map['apiKeyEnabled'],
        pulumi.decodeBool,
      ),
      endpointUri: pulumi.decodeInput(map['endpointUri'], pulumi.decodeString),
      providers: pulumi.decodeOptionalInput(
        map['providers'],
        (value) => pulumi.decodeObjectList(value, ProviderResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      storageAccount: pulumi.decodeOptionalInput(
        map['storageAccount'],
        pulumi.decodeString,
      ),
      usable: pulumi.decodeInput(map['usable'], pulumi.decodeString),
    );
  }
}
