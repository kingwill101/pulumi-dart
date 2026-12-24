// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_resource_column_definition.dart';
import 'custom_resource_subresources.dart';
import 'custom_resource_validation.dart';
import 'selectable_field.dart';

/// CustomResourceDefinitionVersion describes a version for CRD.
class const CustomResourceDefinitionVersion({
  /// additionalPrinterColumns specifies additional columns returned in Table output. See https://kubernetes.io/docs/reference/using-api/api-concepts/#receiving-resources-as-tables for details. If no columns are specified, a single column displaying the age of the custom resource is used.
  final pulumi.Input<List<CustomResourceColumnDefinition>?>?
  additionalPrinterColumns,

  /// deprecated indicates this version of the custom resource API is deprecated. When set to true, API requests to this version receive a warning header in the server response. Defaults to false.
  final pulumi.Input<bool?>? deprecated,

  /// deprecationWarning overrides the default warning returned to API clients. May only be set when `deprecated` is true. The default warning indicates this version is deprecated and recommends use of the newest served version of equal or greater stability, if one exists.
  final pulumi.Input<String?>? deprecationWarning,

  /// name is the version name, e.g. “v1”, “v2beta1”, etc. The custom resources are served under this version at `/apis/&lt;group&gt;/&lt;version&gt;/...` if `served` is true.
  required final pulumi.Input<String> name,

  /// schema describes the schema used for validation, pruning, and defaulting of this version of the custom resource.
  final pulumi.Input<CustomResourceValidation?>? schema,

  /// selectableFields specifies paths to fields that may be used as field selectors. A maximum of 8 selectable fields are allowed. See https://kubernetes.io/docs/concepts/overview/working-with-objects/field-selectors
  final pulumi.Input<List<SelectableField>?>? selectableFields,

  /// served is a flag enabling/disabling this version from being served via REST APIs
  required final pulumi.Input<bool> served,

  /// storage indicates this version should be used when persisting custom resources to storage. There must be exactly one version with storage=true.
  required final pulumi.Input<bool> storage,

  /// subresources specify what subresources this version of the defined custom resource have.
  final pulumi.Input<CustomResourceSubresources?>? subresources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalPrinterColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomResourceColumnDefinition>,
            List<Map<String, dynamic>>
          >(
            additionalPrinterColumns,
            (value) =>
                pulumi.Input.encodeList<
                  CustomResourceColumnDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deprecated': ?deprecated,
      'deprecationWarning': ?deprecationWarning,
      'name': name,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            CustomResourceValidation,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'selectableFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<SelectableField>,
            List<Map<String, dynamic>>
          >(
            selectableFields,
            (value) =>
                pulumi.Input.encodeList<SelectableField, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'served': served,
      'storage': storage,
      'subresources':
          ?pulumi.Input.mapOptionalInputValue<
            CustomResourceSubresources,
            Map<String, dynamic>
          >(subresources, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalPrinterColumns: pulumi.decodeOptionalInput(
        map['additionalPrinterColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomResourceColumnDefinition.fromMap,
        ),
      ),
      deprecated: pulumi.decodeOptionalInput(
        map['deprecated'],
        pulumi.decodeBool,
      ),
      deprecationWarning: pulumi.decodeOptionalInput(
        map['deprecationWarning'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        CustomResourceValidation.fromMap,
      ),
      selectableFields: pulumi.decodeOptionalInput(
        map['selectableFields'],
        (value) => pulumi.decodeObjectList(value, SelectableField.fromMap),
      ),
      served: pulumi.decodeInput(map['served'], pulumi.decodeBool),
      storage: pulumi.decodeInput(map['storage'], pulumi.decodeBool),
      subresources: pulumi.decodeOptionalObjectInput(
        map['subresources'],
        CustomResourceSubresources.fromMap,
      ),
    );
  }
}
