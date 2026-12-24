// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'taxonomy_activated_policy_types_item_datacatalog_v1beta1.dart';

/// {@template pulumi_datacatalog_v1beta1_taxonomy_datacatalog_v1beta1_args_doc}
/// The set of arguments for Taxonomy.
/// {@endtemplate}
/// {@macro pulumi_datacatalog_v1beta1_taxonomy_datacatalog_v1beta1_args_doc}
class const TaxonomyDatacatalogV1beta1Args({
  /// Optional. A list of policy types that are activated for this taxonomy. If not set, defaults to an empty list.
  final pulumi.Input<List<TaxonomyActivatedPolicyTypesItemDatacatalogV1beta1>?>?
  activatedPolicyTypes,

  /// Optional. Description of this taxonomy. It must: contain only unicode characters, tabs, newlines, carriage returns and page breaks; and be at most 2000 bytes long when encoded in UTF-8. If not set, defaults to an empty description.
  final pulumi.Input<String?>? description,

  /// User defined name of this taxonomy. It must: contain only unicode letters, numbers, underscores, dashes and spaces; not start or end with spaces; and be at most 200 bytes long when encoded in UTF-8. The taxonomy display name must be unique within an organization.
  required final pulumi.Input<String> displayName,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activatedPolicyTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaxonomyActivatedPolicyTypesItemDatacatalogV1beta1>,
            List<String>
          >(
            activatedPolicyTypes,
            (value) =>
                pulumi.Input.encodeList<
                  TaxonomyActivatedPolicyTypesItemDatacatalogV1beta1,
                  String
                >(value, (value) => value.wireValue),
          ),
      'description': ?description,
      'displayName': displayName,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activatedPolicyTypes: pulumi.decodeOptionalInput(
        map['activatedPolicyTypes'],
        (value) => pulumi.decodeEnumList(
          value,
          TaxonomyActivatedPolicyTypesItemDatacatalogV1beta1.fromValue,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
