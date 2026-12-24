// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_reference_response.dart';
import 'linked_service_reference_response.dart';

/// Reference objects for custom activity
class const CustomActivityReferenceObjectResponse({
  /// Dataset references.
  final pulumi.Input<List<DatasetReferenceResponse>?>? datasets,

  /// Linked service references.
  final pulumi.Input<List<LinkedServiceReferenceResponse>?>? linkedServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasets':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            datasets,
            (value) =>
                pulumi.Input.encodeList<
                  DatasetReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linkedServices':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedServiceReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            linkedServices,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedServiceReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasets: pulumi.decodeOptionalInput(
        map['datasets'],
        (value) =>
            pulumi.decodeObjectList(value, DatasetReferenceResponse.fromMap),
      ),
      linkedServices: pulumi.decodeOptionalInput(
        map['linkedServices'],
        (value) => pulumi.decodeObjectList(
          value,
          LinkedServiceReferenceResponse.fromMap,
        ),
      ),
    );
  }
}
