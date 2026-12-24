import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_core_network_function_template_response.dart';
import 'azure_operator_nexus_network_function_template_response.dart';

/// Virtual network function network function definition version properties.
class const VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponse({
  /// The deployment parameters of the network function definition version.
  final pulumi.Input<String?>? deployParameters,

  /// The network function definition version description.
  final pulumi.Input<String?>? description,

  /// Virtual network function template.
  final pulumi.Input<dynamic>? networkFunctionTemplate,

  /// The network function type.
  /// Expected value is 'VirtualNetworkFunction'.
  required final pulumi.Input<String> networkFunctionType,

  /// The provisioning state of the network function definition version resource.
  required final pulumi.Input<String> provisioningState,

  /// The network function definition version state.
  required final pulumi.Input<String> versionState,
}) {
  /// Typed view of [networkFunctionTemplate].
  pulumi.Output<
    VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnion?
  >?
  get networkFunctionTemplateValue => switch (networkFunctionTemplate) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnion?
      >(
        input,
        (value) => value == null
            ? null
            : VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployParameters': ?deployParameters,
      'description': ?description,
      'networkFunctionTemplate': ?networkFunctionTemplate,
      'networkFunctionType': networkFunctionType,
      'provisioningState': provisioningState,
      'versionState': versionState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployParameters: pulumi.decodeOptionalInput(
        map['deployParameters'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      networkFunctionTemplate: pulumi.decodeOptionalInput(
        map['networkFunctionTemplate'],
        (value) => value,
      ),
      networkFunctionType: pulumi.decodeInput(
        map['networkFunctionType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      versionState: pulumi.decodeInput(
        map['versionState'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'nfviType' wire property.
sealed class VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnion
    item =>
      item,
    AzureCoreNetworkFunctionTemplateResponse item =>
      VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnionAsAzureCoreNetworkFunctionTemplateResponse(
        item,
      ),
    AzureOperatorNexusNetworkFunctionTemplateResponse item =>
      VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnionAsAzureOperatorNexusNetworkFunctionTemplateResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['nfviType']) {
    'AzureCore' =>
      VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnionAsAzureCoreNetworkFunctionTemplateResponse(
        AzureCoreNetworkFunctionTemplateResponse.fromMap(map),
      ),
    'AzureOperatorNexus' =>
      VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnionAsAzureOperatorNexusNetworkFunctionTemplateResponse(
        AzureOperatorNexusNetworkFunctionTemplateResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnion discriminator',
    ),
  };
}

final class const VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnionAsAzureCoreNetworkFunctionTemplateResponse(
  final AzureCoreNetworkFunctionTemplateResponse value,
) extends
    VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnion {
  @override
  Map<String, dynamic> toMap() => {'nfviType': 'AzureCore', ...value.toMap()};
}

final class const VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnionAsAzureOperatorNexusNetworkFunctionTemplateResponse(
  final AzureOperatorNexusNetworkFunctionTemplateResponse value,
) extends
    VirtualNetworkFunctionNetworkFunctionDefinitionVersionResponseNetworkFunctionTemplateUnion {
  @override
  Map<String, dynamic> toMap() => {
    'nfviType': 'AzureOperatorNexus',
    ...value.toMap(),
  };
}
