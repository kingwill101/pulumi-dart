// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_application_template_get_application_template_args_doc}
/// Arguments for getApplicationTemplate.
/// {@endtemplate}
/// {@macro pulumi_index_get_application_template_get_application_template_args_doc}
class const GetApplicationTemplateArgs({
  /// Specifies the display name of the templated application.
  final pulumi.Input<String?>? displayName,

  /// Specifies the ID of the templated application.
  ///
  /// &gt; One of `templateId` or `displayName` must be specified.
  final pulumi.Input<String?>? templateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'templateId': ?templateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
    );
  }
}
