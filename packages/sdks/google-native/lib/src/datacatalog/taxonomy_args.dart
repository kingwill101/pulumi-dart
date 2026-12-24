// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'taxonomy_activated_policy_types_item.dart';

/// {@template pulumi_datacatalog_v1_taxonomy_args_doc}
/// The set of arguments for Taxonomy.
/// {@endtemplate}
/// {@macro pulumi_datacatalog_v1_taxonomy_args_doc}
class const TaxonomyArgs({
  /// Optional. A list of policy types that are activated for this taxonomy. If not set, defaults to an empty list.
  final pulumi.Input<List<TaxonomyActivatedPolicyTypesItem>?>?
  activatedPolicyTypes,

  /// Optional. Description of this taxonomy. If not set, defaults to empty. The description must contain only Unicode characters, tabs, newlines, carriage returns, and page breaks, and be at most 2000 bytes long when encoded in UTF-8.
  final pulumi.Input<String?>? description,

  /// User-defined name of this taxonomy. The name can't start or end with spaces, must contain only Unicode letters, numbers, underscores, dashes, and spaces, and be at most 200 bytes long when encoded in UTF-8. The taxonomy display name must be unique within an organization.
  required final pulumi.Input<String> displayName,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activatedPolicyTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaxonomyActivatedPolicyTypesItem>,
            List<String>
          >(
            activatedPolicyTypes,
            (value) =>
                pulumi.Input.encodeList<
                  TaxonomyActivatedPolicyTypesItem,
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
          TaxonomyActivatedPolicyTypesItem.fromValue,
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
