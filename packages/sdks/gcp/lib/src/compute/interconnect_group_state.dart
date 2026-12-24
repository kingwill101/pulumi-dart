// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_group_configured.dart';
import 'interconnect_group_intent.dart';
import 'interconnect_group_interconnect.dart';
import 'interconnect_group_physical_structure.dart';

/// Input properties used for looking up and filtering InterconnectGroup resources.
class const InterconnectGroupState({
  /// The status of the group as configured. This has the same
  /// structure as the operational field reported by the OperationalStatus
  /// method, but does not take into account the operational status of each
  /// resource.
  /// Structure is documented below.
  final pulumi.Input<List<InterconnectGroupConfigured>?>? configureds,

  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// The user's intent for this group. This is the only required field besides
  /// the name that must be specified on group creation.
  /// Structure is documented below.
  final pulumi.Input<InterconnectGroupIntent?>? intent,

  /// Interconnects in the InterconnectGroup. Keys are arbitrary user-specified
  /// strings. Users are encouraged, but not required, to use their preferred
  /// format for resource links as keys.
  /// Note that there are add-members and remove-members methods in gcloud.
  /// The size of this map is limited by an "Interconnects per group" quota.
  /// Structure is documented below.
  final pulumi.Input<List<InterconnectGroupInterconnect>?>? interconnects,

  /// Name of the resource. Provided by the client when the resource is created. The name must be
  /// 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters
  /// long and match the regular expression `a-z?` which means the first
  /// character must be a lowercase letter, and all following characters must be a dash,
  /// lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// An analysis of the physical layout of Interconnects in this
  /// group. Every Interconnect in the group is shown once in this structure.
  /// Structure is documented below.
  final pulumi.Input<List<InterconnectGroupPhysicalStructure>?>?
  physicalStructures,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configureds':
          ?pulumi.Input.mapOptionalInputValue<
            List<InterconnectGroupConfigured>,
            List<Map<String, dynamic>>
          >(
            configureds,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectGroupConfigured,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'intent':
          ?pulumi.Input.mapOptionalInputValue<
            InterconnectGroupIntent,
            Map<String, dynamic>
          >(intent, (value) => value.toMap()),
      'interconnects':
          ?pulumi.Input.mapOptionalInputValue<
            List<InterconnectGroupInterconnect>,
            List<Map<String, dynamic>>
          >(
            interconnects,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectGroupInterconnect,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'physicalStructures':
          ?pulumi.Input.mapOptionalInputValue<
            List<InterconnectGroupPhysicalStructure>,
            List<Map<String, dynamic>>
          >(
            physicalStructures,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectGroupPhysicalStructure,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configureds: pulumi.decodeOptionalInput(
        map['configureds'],
        (value) =>
            pulumi.decodeObjectList(value, InterconnectGroupConfigured.fromMap),
      ),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      intent: pulumi.decodeOptionalObjectInput(
        map['intent'],
        InterconnectGroupIntent.fromMap,
      ),
      interconnects: pulumi.decodeOptionalInput(
        map['interconnects'],
        (value) => pulumi.decodeObjectList(
          value,
          InterconnectGroupInterconnect.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      physicalStructures: pulumi.decodeOptionalInput(
        map['physicalStructures'],
        (value) => pulumi.decodeObjectList(
          value,
          InterconnectGroupPhysicalStructure.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
