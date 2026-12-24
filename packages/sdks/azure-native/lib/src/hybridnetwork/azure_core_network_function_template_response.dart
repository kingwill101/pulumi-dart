import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_core_network_function_arm_template_application_response.dart';
import 'azure_core_network_function_vhd_application_response.dart';

/// Azure virtual network function template.
class const AzureCoreNetworkFunctionTemplateResponse({
  /// Network function applications.
  final pulumi.Input<List<dynamic>?>? networkFunctionApplications,

  /// The network function type.
  /// Expected value is 'AzureCore'.
  required final pulumi.Input<String> nfviType,
}) {
  /// Typed view of [networkFunctionApplications].
  pulumi.Output<
    List<
      AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
    >?
  >?
  get networkFunctionApplicationsValue =>
      networkFunctionApplications?.toOutput().apply<
        List<
          AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
        >?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
                  >(
                    items,
                    AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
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
sealed class AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
    item =>
      item,
    AzureCoreNetworkFunctionArmTemplateApplicationResponse item =>
      AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnionAsAzureCoreNetworkFunctionArmTemplateApplicationResponse(
        item,
      ),
    AzureCoreNetworkFunctionVhdApplicationResponse item =>
      AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnionAsAzureCoreNetworkFunctionVhdApplicationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['artifactType']) {
    'ArmTemplate' =>
      AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnionAsAzureCoreNetworkFunctionArmTemplateApplicationResponse(
        AzureCoreNetworkFunctionArmTemplateApplicationResponse.fromMap(map),
      ),
    'VhdImageFile' =>
      AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnionAsAzureCoreNetworkFunctionVhdApplicationResponse(
        AzureCoreNetworkFunctionVhdApplicationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion discriminator',
    ),
  };
}

final class const AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnionAsAzureCoreNetworkFunctionArmTemplateApplicationResponse(
  final AzureCoreNetworkFunctionArmTemplateApplicationResponse value,
) extends
    AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'artifactType': 'ArmTemplate',
    ...value.toMap(),
  };
}

final class const AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnionAsAzureCoreNetworkFunctionVhdApplicationResponse(
  final AzureCoreNetworkFunctionVhdApplicationResponse value,
) extends
    AzureCoreNetworkFunctionTemplateResponseNetworkFunctionApplicationsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'artifactType': 'VhdImageFile',
    ...value.toMap(),
  };
}
