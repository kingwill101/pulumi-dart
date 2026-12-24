import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_resource_definition_resource_element_template_details_response.dart';
import 'network_function_definition_resource_element_template_details_response.dart';
import 'nfvi_details_response.dart';
import 'referenced_resource_response.dart';

/// network service design version properties.
class const NetworkServiceDesignVersionPropertiesFormatResponse({
  /// The configuration schemas to used to define the values.
  final pulumi.Input<Map<String, ReferencedResourceResponse>?>?
  configurationGroupSchemaReferences,

  /// The network service design version description.
  final pulumi.Input<String?>? description,

  /// The nfvis from the site.
  final pulumi.Input<Map<String, NfviDetailsResponse>?>? nfvisFromSite,

  /// The provisioning state of the network service design version resource.
  required final pulumi.Input<String> provisioningState,

  /// List of resource element template
  final pulumi.Input<List<dynamic>?>? resourceElementTemplates,

  /// The network service design version state.
  required final pulumi.Input<String> versionState,
}) {
  /// Typed view of [resourceElementTemplates].
  pulumi.Output<
    List<
      NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnion
    >?
  >?
  get resourceElementTemplatesValue =>
      resourceElementTemplates?.toOutput().apply<
        List<
          NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnion
        >?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnion
                  >(
                    items,
                    NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationGroupSchemaReferences':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ReferencedResourceResponse>,
            Map<String, Map<String, dynamic>>
          >(
            configurationGroupSchemaReferences,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ReferencedResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'nfvisFromSite':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, NfviDetailsResponse>,
            Map<String, Map<String, dynamic>>
          >(
            nfvisFromSite,
            (value) =>
                pulumi.Input.encodeMapValues<
                  NfviDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'resourceElementTemplates': ?resourceElementTemplates,
      'versionState': versionState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationGroupSchemaReferences: pulumi.decodeOptionalInput(
        map['configurationGroupSchemaReferences'],
        (value) =>
            pulumi.decodeObjectMap(value, ReferencedResourceResponse.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      nfvisFromSite: pulumi.decodeOptionalInput(
        map['nfvisFromSite'],
        (value) => pulumi.decodeObjectMap(value, NfviDetailsResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceElementTemplates: pulumi.decodeOptionalInput(
        map['resourceElementTemplates'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      versionState: pulumi.decodeInput(
        map['versionState'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'resourceElementType' wire property.
sealed class NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnion
    item =>
      item,
    ArmResourceDefinitionResourceElementTemplateDetailsResponse item =>
      NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnionAsArmResourceDefinitionResourceElementTemplateDetailsResponse(
        item,
      ),
    NetworkFunctionDefinitionResourceElementTemplateDetailsResponse item =>
      NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnionAsNetworkFunctionDefinitionResourceElementTemplateDetailsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['resourceElementType']) {
    'ArmResourceDefinition' =>
      NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnionAsArmResourceDefinitionResourceElementTemplateDetailsResponse(
        ArmResourceDefinitionResourceElementTemplateDetailsResponse.fromMap(
          map,
        ),
      ),
    'NetworkFunctionDefinition' =>
      NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnionAsNetworkFunctionDefinitionResourceElementTemplateDetailsResponse(
        NetworkFunctionDefinitionResourceElementTemplateDetailsResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnion discriminator',
    ),
  };
}

final class const NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnionAsArmResourceDefinitionResourceElementTemplateDetailsResponse(
  final ArmResourceDefinitionResourceElementTemplateDetailsResponse value,
) extends
    NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceElementType': 'ArmResourceDefinition',
    ...value.toMap(),
  };
}

final class const NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnionAsNetworkFunctionDefinitionResourceElementTemplateDetailsResponse(
  final NetworkFunctionDefinitionResourceElementTemplateDetailsResponse value,
) extends
    NetworkServiceDesignVersionPropertiesFormatResponseResourceElementTemplatesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceElementType': 'NetworkFunctionDefinition',
    ...value.toMap(),
  };
}
