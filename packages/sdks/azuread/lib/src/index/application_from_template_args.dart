// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_application_from_template_application_from_template_args_doc}
/// The set of arguments for ApplicationFromTemplate.
/// {@endtemplate}
/// {@macro pulumi_index_application_from_template_application_from_template_args_doc}
class const ApplicationFromTemplateArgs({
  /// The display name for the application.
  required final pulumi.Input<String> displayName,

  /// Unique ID for a templated application in the Azure AD App Gallery, from which to create the application. Changing this forces a new resource to be created.
  required final pulumi.Input<String> templateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'templateId': templateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      templateId: pulumi.decodeInput(map['templateId'], pulumi.decodeString),
    );
  }
}
