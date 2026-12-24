// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_resource_definition_condition_apiextensions_k8s_io_v1beta1.dart';
import 'custom_resource_definition_names_apiextensions_k8s_io_v1beta1.dart';

/// CustomResourceDefinitionStatus indicates the state of the CustomResourceDefinition
class const CustomResourceDefinitionStatusApiextensionsK8sIoV1beta1({
  /// acceptedNames are the names that are actually being used to serve discovery. They may be different than the names in spec.
  required final pulumi.Input<
    CustomResourceDefinitionNamesApiextensionsK8sIoV1beta1
  >
  acceptedNames,

  /// conditions indicate state for particular aspects of a CustomResourceDefinition
  final pulumi.Input<
    List<CustomResourceDefinitionConditionApiextensionsK8sIoV1beta1>?
  >?
  conditions,

  /// storedVersions lists all versions of CustomResources that were ever persisted. Tracking these versions allows a migration path for stored versions in etcd. The field is mutable so a migration controller can finish a migration to another version (ensuring no old objects are left in storage), and then remove the rest of the versions from this list. Versions may not be removed from `spec.versions` while they exist in this list.
  required final pulumi.Input<List<String>> storedVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptedNames':
          pulumi.Input.mapInputValue<
            CustomResourceDefinitionNamesApiextensionsK8sIoV1beta1,
            Map<String, dynamic>
          >(acceptedNames, (value) => value.toMap()),
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomResourceDefinitionConditionApiextensionsK8sIoV1beta1>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  CustomResourceDefinitionConditionApiextensionsK8sIoV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storedVersions': storedVersions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptedNames: pulumi.decodeObjectInput(
        map['acceptedNames'],
        CustomResourceDefinitionNamesApiextensionsK8sIoV1beta1.fromMap,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomResourceDefinitionConditionApiextensionsK8sIoV1beta1.fromMap,
        ),
      ),
      storedVersions: pulumi.decodeInput(
        map['storedVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
