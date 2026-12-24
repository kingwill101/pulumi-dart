import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_core_network_function_arm_template_application.dart';
import 'azure_core_network_function_vhd_application.dart';

/// Azure virtual network function template.
class const AzureCoreNetworkFunctionTemplate({
  /// Network function applications.
  final pulumi.Input<List<dynamic>?>? networkFunctionApplications,

  /// The network function type.
  /// Expected value is 'AzureCore'.
  required final pulumi.Input<String> nfviType,
}) {
  /// Typed view of [networkFunctionApplications].
  pulumi.Output<
    List<AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnion>?
  >?
  get networkFunctionApplicationsValue =>
      networkFunctionApplications?.toOutput().apply<
        List<AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnion>?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnion
                  >(
                    items,
                    AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnion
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
sealed class AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnion item =>
      item,
    AzureCoreNetworkFunctionArmTemplateApplication item =>
      AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnionAsAzureCoreNetworkFunctionArmTemplateApplication(
        item,
      ),
    AzureCoreNetworkFunctionVhdApplication item =>
      AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnionAsAzureCoreNetworkFunctionVhdApplication(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['artifactType']) {
    'ArmTemplate' =>
      AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnionAsAzureCoreNetworkFunctionArmTemplateApplication(
        AzureCoreNetworkFunctionArmTemplateApplication.fromMap(map),
      ),
    'VhdImageFile' =>
      AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnionAsAzureCoreNetworkFunctionVhdApplication(
        AzureCoreNetworkFunctionVhdApplication.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnion discriminator',
    ),
  };
}

final class const AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnionAsAzureCoreNetworkFunctionArmTemplateApplication(
  final AzureCoreNetworkFunctionArmTemplateApplication value,
) extends AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'artifactType': 'ArmTemplate',
    ...value.toMap(),
  };
}

final class const AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnionAsAzureCoreNetworkFunctionVhdApplication(
  final AzureCoreNetworkFunctionVhdApplication value,
) extends AzureCoreNetworkFunctionTemplateNetworkFunctionApplicationsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'artifactType': 'VhdImageFile',
    ...value.toMap(),
  };
}
