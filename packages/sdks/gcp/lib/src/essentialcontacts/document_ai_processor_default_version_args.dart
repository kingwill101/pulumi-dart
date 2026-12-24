// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_essentialcontacts_document_ai_processor_default_version_document_ai_processor_default_version_args_doc}
/// The set of arguments for DocumentAiProcessorDefaultVersion.
/// {@endtemplate}
/// {@macro pulumi_essentialcontacts_document_ai_processor_default_version_document_ai_processor_default_version_args_doc}
class const DocumentAiProcessorDefaultVersionArgs({
  /// The processor to set the version on.
  required final pulumi.Input<String> processor,

  /// The version to set. Using `stable` or `rc` will cause the API to return the latest version in that release channel.
  /// Apply `lifecycle.ignore_changes` to the `version` field to suppress this diff.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'processor': processor, 'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      processor: pulumi.decodeInput(map['processor'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
