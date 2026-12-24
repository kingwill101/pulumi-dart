import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_operator_nexus_network_function_arm_template_application_response.dart';
import 'azure_operator_nexus_network_function_image_application_response.dart';

/// Azure Operator Distributed Services network function template.
class const AzureOperatorNexusNetworkFunctionTemplateResponse({
  /// Network function applications.
  final pulumi.Input<List<dynamic>?>? networkFunctionApplications,

  /// The network function type.
  /// Expected value is 'AzureOperatorNexus'.
  required final pulumi.Input<String> nfviType,
}) {
  /// Typed view of [networkFunctionApplications].
  pulumi.Output<
    List<
      AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
    >?
  >?
  get networkFunctionApplicationsValue =>
      networkFunctionApplications?.toOutput().apply<
        List<
          AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
        >?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
                  >(
                    items,
                    AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkFunctionApplications': ?networkFunctionApplications,
      'nfviType': nfviType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkFunctionApplications: pulumi.decodeOptionalInput(
        map['networkFunctionApplications'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      nfviType: pulumi.decodeInput(map['nfviType'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'artifactType' wire property.
sealed class AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
    item =>
      item,
    AzureOperatorNexusNetworkFunctionArmTemplateApplicationResponse item =>
      AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnionAsAzureOperatorNexusNetworkFunctionArmTemplateApplicationResponse(
        item,
      ),
    AzureOperatorNexusNetworkFunctionImageApplicationResponse item =>
      AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnionAsAzureOperatorNexusNetworkFunctionImageApplicationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['artifactType']) {
    'ArmTemplate' =>
      AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnionAsAzureOperatorNexusNetworkFunctionArmTemplateApplicationResponse(
        AzureOperatorNexusNetworkFunctionArmTemplateApplicationResponse.fromMap(
          map,
        ),
      ),
    'ImageFile' =>
      AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnionAsAzureOperatorNexusNetworkFunctionImageApplicationResponse(
        AzureOperatorNexusNetworkFunctionImageApplicationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion discriminator',
    ),
  };
}

final class const AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnionAsAzureOperatorNexusNetworkFunctionArmTemplateApplicationResponse(
  final AzureOperatorNexusNetworkFunctionArmTemplateApplicationResponse value,
) extends
    AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'artifactType': 'ArmTemplate',
    ...value.toMap(),
  };
}

final class const AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnionAsAzureOperatorNexusNetworkFunctionImageApplicationResponse(
  final AzureOperatorNexusNetworkFunctionImageApplicationResponse value,
) extends
    AzureOperatorNexusNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'artifactType': 'ImageFile',
    ...value.toMap(),
  };
}
