// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billingtrust_list_assessment_upload_token_args_doc}
/// Arguments for listAssessmentUploadToken.
/// {@endtemplate}
/// {@macro pulumi_billingtrust_list_assessment_upload_token_args_doc}
class const ListAssessmentUploadTokenArgs({
  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceUri': resourceUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
