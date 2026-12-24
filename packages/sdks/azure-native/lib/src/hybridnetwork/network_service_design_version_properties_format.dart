import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_resource_definition_resource_element_template_details.dart';
import 'network_function_definition_resource_element_template_details.dart';
import 'nfvi_details.dart';
import 'referenced_resource.dart';

/// network service design version properties.
class const NetworkServiceDesignVersionPropertiesFormat({
  /// The configuration schemas to used to define the values.
  final pulumi.Input<Map<String, ReferencedResource>?>?
  configurationGroupSchemaReferences,

  /// The network service design version description.
  final pulumi.Input<String?>? description,

  /// The nfvis from the site.
  final pulumi.Input<Map<String, NfviDetails>?>? nfvisFromSite,

  /// List of resource element template
  final pulumi.Input<List<dynamic>?>? resourceElementTemplates,
}) {
  /// Typed view of [resourceElementTemplates].
  pulumi.Output<
    List<
      NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnion
    >?
  >?
  get resourceElementTemplatesValue =>
      resourceElementTemplates?.toOutput().apply<
        List<
          NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnion
        >?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnion
                  >(
                    items,
                    NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationGroupSchemaReferences':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ReferencedResource>,
            Map<String, Map<String, dynamic>>
          >(
            configurationGroupSchemaReferences,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ReferencedResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'nfvisFromSite':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, NfviDetails>,
            Map<String, Map<String, dynamic>>
          >(
            nfvisFromSite,
            (value) =>
                pulumi.Input.encodeMapValues<NfviDetails, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceElementTemplates': ?resourceElementTemplates,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationGroupSchemaReferences: pulumi.decodeOptionalInput(
        map['configurationGroupSchemaReferences'],
        (value) => pulumi.decodeObjectMap(value, ReferencedResource.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      nfvisFromSite: pulumi.decodeOptionalInput(
        map['nfvisFromSite'],
        (value) => pulumi.decodeObjectMap(value, NfviDetails.fromMap),
      ),
      resourceElementTemplates: pulumi.decodeOptionalInput(
        map['resourceElementTemplates'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}

/// Typed variants selected by the 'resourceElementType' wire property.
sealed class NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnion
    item =>
      item,
    ArmResourceDefinitionResourceElementTemplateDetails item =>
      NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnionAsArmResourceDefinitionResourceElementTemplateDetails(
        item,
      ),
    NetworkFunctionDefinitionResourceElementTemplateDetails item =>
      NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnionAsNetworkFunctionDefinitionResourceElementTemplateDetails(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['resourceElementType']) {
    'ArmResourceDefinition' =>
      NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnionAsArmResourceDefinitionResourceElementTemplateDetails(
        ArmResourceDefinitionResourceElementTemplateDetails.fromMap(map),
      ),
    'NetworkFunctionDefinition' =>
      NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnionAsNetworkFunctionDefinitionResourceElementTemplateDetails(
        NetworkFunctionDefinitionResourceElementTemplateDetails.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnion discriminator',
    ),
  };
}

final class const NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnionAsArmResourceDefinitionResourceElementTemplateDetails(
  final ArmResourceDefinitionResourceElementTemplateDetails value,
) extends
    NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceElementType': 'ArmResourceDefinition',
    ...value.toMap(),
  };
}

final class const NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnionAsNetworkFunctionDefinitionResourceElementTemplateDetails(
  final NetworkFunctionDefinitionResourceElementTemplateDetails value,
) extends
    NetworkServiceDesignVersionPropertiesFormatResourceElementTemplatesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resourceElementType': 'NetworkFunctionDefinition',
    ...value.toMap(),
  };
}
