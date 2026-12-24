// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entry_type_required_aspect.dart';

/// {@template pulumi_dataplex_entry_type_entry_type_args_doc}
/// The set of arguments for EntryType.
/// {@endtemplate}
/// {@macro pulumi_dataplex_entry_type_entry_type_args_doc}
class const EntryTypeArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the EntryType.
  final pulumi.Input<String?>? description,

  /// User friendly display name.
  final pulumi.Input<String?>? displayName,

  /// The entry type id of the entry type.
  final pulumi.Input<String?>? entryTypeId,

  /// User-defined labels for the EntryType.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location where entry type will be created in.
  final pulumi.Input<String?>? location,

  /// The platform that Entries of this type belongs to.
  final pulumi.Input<String?>? platform,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// AspectInfo for the entry type.
  /// Structure is documented below.
  final pulumi.Input<List<EntryTypeRequiredAspect>?>? requiredAspects,

  /// The system that Entries of this type belongs to.
  final pulumi.Input<String?>? system,

  /// Indicates the class this Entry Type belongs to, for example, TABLE, DATABASE, MODEL.
  final pulumi.Input<List<String>?>? typeAliases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'entryTypeId': ?entryTypeId,
      'labels': ?labels,
      'location': ?location,
      'platform': ?platform,
      'project': ?project,
      'requiredAspects':
          ?pulumi.Input.mapOptionalInputValue<
            List<EntryTypeRequiredAspect>,
            List<Map<String, dynamic>>
          >(
            requiredAspects,
            (value) =>
                pulumi.Input.encodeList<
                  EntryTypeRequiredAspect,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'system': ?system,
      'typeAliases': ?typeAliases,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      entryTypeId: pulumi.decodeOptionalInput(
        map['entryTypeId'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requiredAspects: pulumi.decodeOptionalInput(
        map['requiredAspects'],
        (value) =>
            pulumi.decodeObjectList(value, EntryTypeRequiredAspect.fromMap),
      ),
      system: pulumi.decodeOptionalInput(map['system'], pulumi.decodeString),
      typeAliases: pulumi.decodeOptionalInput(
        map['typeAliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
