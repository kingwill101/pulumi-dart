// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_resource_definition_condition_patch.dart';
import 'custom_resource_definition_names_patch.dart';

/// CustomResourceDefinitionStatus indicates the state of the CustomResourceDefinition
class const CustomResourceDefinitionStatusPatch({
  /// acceptedNames are the names that are actually being used to serve discovery. They may be different than the names in spec.
  final pulumi.Input<CustomResourceDefinitionNamesPatch?>? acceptedNames,

  /// conditions indicate state for particular aspects of a CustomResourceDefinition
  final pulumi.Input<List<CustomResourceDefinitionConditionPatch>?>? conditions,

  /// The generation observed by the CRD controller.
  final pulumi.Input<int?>? observedGeneration,

  /// storedVersions lists all versions of CustomResources that were ever persisted. Tracking these versions allows a migration path for stored versions in etcd. The field is mutable so a migration controller can finish a migration to another version (ensuring no old objects are left in storage), and then remove the rest of the versions from this list. Versions may not be removed from `spec.versions` while they exist in this list.
  final pulumi.Input<List<String>?>? storedVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptedNames':
          ?pulumi.Input.mapOptionalInputValue<
            CustomResourceDefinitionNamesPatch,
            Map<String, dynamic>
          >(acceptedNames, (value) => value.toMap()),
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomResourceDefinitionConditionPatch>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  CustomResourceDefinitionConditionPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'observedGeneration': ?observedGeneration,
      'storedVersions': ?storedVersions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptedNames: pulumi.decodeOptionalObjectInput(
        map['acceptedNames'],
        CustomResourceDefinitionNamesPatch.fromMap,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomResourceDefinitionConditionPatch.fromMap,
        ),
      ),
      observedGeneration: pulumi.decodeOptionalInput(
        map['observedGeneration'],
        pulumi.decodeInt,
      ),
      storedVersions: pulumi.decodeOptionalInput(
        map['storedVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
