// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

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
