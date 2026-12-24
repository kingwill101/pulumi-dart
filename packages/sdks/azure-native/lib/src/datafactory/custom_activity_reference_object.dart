// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_reference.dart';
import 'linked_service_reference.dart';

/// Reference objects for custom activity
class const CustomActivityReferenceObject({
  /// Dataset references.
  final pulumi.Input<List<DatasetReference>?>? datasets,

  /// Linked service references.
  final pulumi.Input<List<LinkedServiceReference>?>? linkedServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasets':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetReference>,
            List<Map<String, dynamic>>
          >(
            datasets,
            (value) =>
                pulumi.Input.encodeList<DatasetReference, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'linkedServices':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedServiceReference>,
            List<Map<String, dynamic>>
          >(
            linkedServices,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedServiceReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasets: pulumi.decodeOptionalInput(
        map['datasets'],
        (value) => pulumi.decodeObjectList(value, DatasetReference.fromMap),
      ),
      linkedServices: pulumi.decodeOptionalInput(
        map['linkedServices'],
        (value) =>
            pulumi.decodeObjectList(value, LinkedServiceReference.fromMap),
      ),
    );
  }
}
