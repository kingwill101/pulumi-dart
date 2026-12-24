// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiRagFileRagFileParsingConfigLayoutParser({
  /// The maximum number of requests the job is allowed to make to the
  /// Document AI processor per minute.
  final pulumi.Input<int?>? maxParsingRequestsPerMin,

  /// The full resource name of a Document AI processor or processor version
  /// of type `LAYOUT_PARSER_PROCESSOR`. Format:
  /// `projects/{project_id}/locations/{location}/processors/{processor_id}` or
  /// `projects/{project_id}/locations/{location}/processors/{processor_id}/processorVersions/{processor_version_id}`.
  final pulumi.Input<String?>? processorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxParsingRequestsPerMin': ?maxParsingRequestsPerMin,
      'processorName': ?processorName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxParsingRequestsPerMin: pulumi.decodeOptionalInput(
        map['maxParsingRequestsPerMin'],
        pulumi.decodeInt,
      ),
      processorName: pulumi.decodeOptionalInput(
        map['processorName'],
        pulumi.decodeString,
      ),
    );
  }
}
