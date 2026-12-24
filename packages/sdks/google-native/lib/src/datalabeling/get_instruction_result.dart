// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datalabeling_v1beta1_csv_instruction_response.dart';
import 'google_cloud_datalabeling_v1beta1_pdf_instruction_response.dart';

/// Result data returned by getInstruction.
class const GetInstructionResult({
  /// The names of any related resources that are blocking changes to the instruction.
  final List<String>? blockingResources,

  /// Creation time of instruction.
  final String? createTime,

  /// Deprecated: this instruction format is not supported any more. Instruction from a CSV file, such as for classification task. The CSV file should have exact two columns, in the following format: * The first column is labeled data, such as an image reference, text. * The second column is comma separated labels associated with data.
  final GoogleCloudDatalabelingV1beta1CsvInstructionResponse? csvInstruction,

  /// The data type of this instruction.
  final String? dataType,

  /// Optional. User-provided description of the instruction. The description can be up to 10000 characters long.
  final String? description,

  /// The display name of the instruction. Maximum of 64 characters.
  final String? displayName,

  /// Instruction resource name, format: projects/{project_id}/instructions/{instruction_id}
  final String? name,

  /// Instruction from a PDF document. The PDF should be in a Cloud Storage bucket.
  final GoogleCloudDatalabelingV1beta1PdfInstructionResponse? pdfInstruction,

  /// Last update time of instruction.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockingResources': ?blockingResources,
      'createTime': ?createTime,
      'csvInstruction': ?csvInstruction?.toMap(),
      'dataType': ?dataType,
      'description': ?description,
      'displayName': ?displayName,
      'name': ?name,
      'pdfInstruction': ?pdfInstruction?.toMap(),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockingResources: pulumi.decodeOptional(
        map['blockingResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      csvInstruction: pulumi.decodeNullableObject(
        map['csvInstruction'],
        GoogleCloudDatalabelingV1beta1CsvInstructionResponse.fromMap,
      ),
      dataType: pulumi.decodeOptional(map['dataType'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pdfInstruction: pulumi.decodeNullableObject(
        map['pdfInstruction'],
        GoogleCloudDatalabelingV1beta1PdfInstructionResponse.fromMap,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
