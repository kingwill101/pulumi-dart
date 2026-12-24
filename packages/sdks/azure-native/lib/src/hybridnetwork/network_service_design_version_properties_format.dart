// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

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
