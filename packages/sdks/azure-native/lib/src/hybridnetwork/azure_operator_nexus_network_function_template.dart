import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_operator_nexus_network_function_arm_template_application.dart';
import 'azure_operator_nexus_network_function_image_application.dart';

/// Azure Operator Distributed Services network function template.
class const AzureOperatorNexusNetworkFunctionTemplate({
  /// Network function applications.
  final pulumi.Input<List<dynamic>?>? networkFunctionApplications,

  /// The network function type.
  /// Expected value is 'AzureOperatorNexus'.
  required final pulumi.Input<String> nfviType,
}) {
  /// Typed view of [networkFunctionApplications].
  pulumi.Output<
    List<
      AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnion
    >?
  >?
  get networkFunctionApplicationsValue =>
      networkFunctionApplications?.toOutput().apply<
        List<
          AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnion
        >?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnion
                  >(
                    items,
                    AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnion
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
sealed class AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnion
    item =>
      item,
    AzureOperatorNexusNetworkFunctionArmTemplateApplication item =>
      AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnionAsAzureOperatorNexusNetworkFunctionArmTemplateApplication(
        item,
      ),
    AzureOperatorNexusNetworkFunctionImageApplication item =>
      AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnionAsAzureOperatorNexusNetworkFunctionImageApplication(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['artifactType']) {
    'ArmTemplate' =>
      AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnionAsAzureOperatorNexusNetworkFunctionArmTemplateApplication(
        AzureOperatorNexusNetworkFunctionArmTemplateApplication.fromMap(map),
      ),
    'ImageFile' =>
      AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnionAsAzureOperatorNexusNetworkFunctionImageApplication(
        AzureOperatorNexusNetworkFunctionImageApplication.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnion discriminator',
    ),
  };
}

final class const AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnionAsAzureOperatorNexusNetworkFunctionArmTemplateApplication(
  final AzureOperatorNexusNetworkFunctionArmTemplateApplication value,
) extends
    AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'artifactType': 'ArmTemplate',
    ...value.toMap(),
  };
}

final class const AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnionAsAzureOperatorNexusNetworkFunctionImageApplication(
  final AzureOperatorNexusNetworkFunctionImageApplication value,
) extends
    AzureOperatorNexusNetworkFunctionTemplateNetworkFunctionApplicationsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'artifactType': 'ImageFile',
    ...value.toMap(),
  };
}
