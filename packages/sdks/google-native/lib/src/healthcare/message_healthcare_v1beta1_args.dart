// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'patient_id_healthcare_v1beta1.dart';
import 'schematized_data_healthcare_v1beta1.dart';

/// {@template pulumi_healthcare_v1beta1_message_healthcare_v1beta1_args_doc}
/// The set of arguments for Message.
/// {@endtemplate}
/// {@macro pulumi_healthcare_v1beta1_message_healthcare_v1beta1_args_doc}
class const MessageHealthcareV1beta1Args({
  /// Raw message bytes.
  final pulumi.Input<String?>? data,
  required final pulumi.Input<String> datasetId,
  required final pulumi.Input<String> hl7V2StoreId,

  /// User-supplied key-value pairs used to organize HL7v2 stores. Label keys must be between 1 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, and must conform to the following PCRE regular expression: \p{Ll}\p{Lo}{0,62} Label values are optional, must be between 1 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, and must conform to the following PCRE regular expression: [\p{Ll}\p{Lo}\p{N}_-]{0,63} No more than 64 labels can be associated with a given store.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// The message type for this message. MSH-9.1.
  final pulumi.Input<String?>? messageType,

  /// Resource name of the Message, of the form `projects/{project_id}/locations/{location_id}/datasets/{dataset_id}/hl7V2Stores/{hl7_v2_store_id}/messages/{message_id}`. Assigned by the server.
  final pulumi.Input<String?>? name,

  /// All patient IDs listed in the PID-2, PID-3, and PID-4 segments of this message.
  final pulumi.Input<List<PatientIdHealthcareV1beta1>?>? patientIds,
  final pulumi.Input<String?>? project,

  /// The parsed version of the raw message data schematized according to this store's schemas and type definitions.
  final pulumi.Input<SchematizedDataHealthcareV1beta1?>? schematizedData,

  /// The hospital that this message came from. MSH-4.
  final pulumi.Input<String?>? sendFacility,

  /// The datetime the sending application sent this message. MSH-7.
  final pulumi.Input<String?>? sendTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': ?data,
      'datasetId': datasetId,
      'hl7V2StoreId': hl7V2StoreId,
      'labels': ?labels,
      'location': ?location,
      'messageType': ?messageType,
      'name': ?name,
      'patientIds':
          ?pulumi.Input.mapOptionalInputValue<
            List<PatientIdHealthcareV1beta1>,
            List<Map<String, dynamic>>
          >(
            patientIds,
            (value) =>
                pulumi.Input.encodeList<
                  PatientIdHealthcareV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'schematizedData':
          ?pulumi.Input.mapOptionalInputValue<
            SchematizedDataHealthcareV1beta1,
            Map<String, dynamic>
          >(schematizedData, (value) => value.toMap()),
      'sendFacility': ?sendFacility,
      'sendTime': ?sendTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      hl7V2StoreId: pulumi.decodeInput(
        map['hl7V2StoreId'],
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
      messageType: pulumi.decodeOptionalInput(
        map['messageType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      patientIds: pulumi.decodeOptionalInput(
        map['patientIds'],
        (value) =>
            pulumi.decodeObjectList(value, PatientIdHealthcareV1beta1.fromMap),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      schematizedData: pulumi.decodeOptionalObjectInput(
        map['schematizedData'],
        SchematizedDataHealthcareV1beta1.fromMap,
      ),
      sendFacility: pulumi.decodeOptionalInput(
        map['sendFacility'],
        pulumi.decodeString,
      ),
      sendTime: pulumi.decodeOptionalInput(
        map['sendTime'],
        pulumi.decodeString,
      ),
    );
  }
}
