// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_healthcare_v1beta1_get_message_healthcare_v1beta1_args_doc}
/// Arguments for getMessage.
/// {@endtemplate}
/// {@macro pulumi_healthcare_v1beta1_get_message_healthcare_v1beta1_args_doc}
class const GetMessageHealthcareV1beta1Args({
  required final pulumi.Input<String> datasetId,
  required final pulumi.Input<String> hl7V2StoreId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> messageId,
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': datasetId,
      'hl7V2StoreId': hl7V2StoreId,
      'location': location,
      'messageId': messageId,
      'project': ?project,
      'view': ?view,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      hl7V2StoreId: pulumi.decodeInput(
        map['hl7V2StoreId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      messageId: pulumi.decodeInput(map['messageId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      view: pulumi.decodeOptionalInput(map['view'], pulumi.decodeString),
    );
  }
}
