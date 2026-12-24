import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_core_network_function_template.dart';
import 'azure_operator_nexus_network_function_template.dart';

/// Virtual network function network function definition version properties.
class const VirtualNetworkFunctionNetworkFunctionDefinitionVersion({
  /// The deployment parameters of the network function definition version.
  final pulumi.Input<String?>? deployParameters,

  /// The network function definition version description.
  final pulumi.Input<String?>? description,

  /// Virtual network function template.
  final pulumi.Input<dynamic>? networkFunctionTemplate,

  /// The network function type.
  /// Expected value is 'VirtualNetworkFunction'.
  required final pulumi.Input<String> networkFunctionType,
}) {
  /// Typed view of [networkFunctionTemplate].
  pulumi.Output<
    VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnion?
  >?
  get networkFunctionTemplateValue => switch (networkFunctionTemplate) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnion?
      >(
        input,
        (value) => value == null
            ? null
            : VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnion.fromValue(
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
    );
  }
}

/// Typed variants selected by the 'nfviType' wire property.
sealed class VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnion
    item =>
      item,
    AzureCoreNetworkFunctionTemplate item =>
      VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnionAsAzureCoreNetworkFunctionTemplate(
        item,
      ),
    AzureOperatorNexusNetworkFunctionTemplate item =>
      VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnionAsAzureOperatorNexusNetworkFunctionTemplate(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['nfviType']) {
    'AzureCore' =>
      VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnionAsAzureCoreNetworkFunctionTemplate(
        AzureCoreNetworkFunctionTemplate.fromMap(map),
      ),
    'AzureOperatorNexus' =>
      VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnionAsAzureOperatorNexusNetworkFunctionTemplate(
        AzureOperatorNexusNetworkFunctionTemplate.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnion discriminator',
    ),
  };
}

final class const VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnionAsAzureCoreNetworkFunctionTemplate(
  final AzureCoreNetworkFunctionTemplate value,
) extends
    VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnion {
  @override
  Map<String, dynamic> toMap() => {'nfviType': 'AzureCore', ...value.toMap()};
}

final class const VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnionAsAzureOperatorNexusNetworkFunctionTemplate(
  final AzureOperatorNexusNetworkFunctionTemplate value,
) extends
    VirtualNetworkFunctionNetworkFunctionDefinitionVersionNetworkFunctionTemplateUnion {
  @override
  Map<String, dynamic> toMap() => {
    'nfviType': 'AzureOperatorNexus',
    ...value.toMap(),
  };
}
