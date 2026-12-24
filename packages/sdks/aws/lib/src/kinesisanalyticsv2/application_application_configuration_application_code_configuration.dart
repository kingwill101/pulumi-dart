// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_application_configuration_application_code_configuration_code_content.dart';

class const ApplicationApplicationConfigurationApplicationCodeConfiguration({
  /// Location and type of the application code. See `codeContent` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationApplicationCodeConfigurationCodeContent?
  >?
  codeContent,

  /// Whether the code content is in text or zip format. Valid values: `PLAINTEXT`, `ZIPFILE`.
  required final pulumi.Input<String> codeContentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeContent':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationApplicationCodeConfigurationCodeContent,
            Map<String, dynamic>
          >(codeContent, (value) => value.toMap()),
      'codeContentType': codeContentType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeContent: pulumi.decodeOptionalObjectInput(
        map['codeContent'],
        ApplicationApplicationConfigurationApplicationCodeConfigurationCodeContent
            .fromMap,
      ),
      codeContentType: pulumi.decodeInput(
        map['codeContentType'],
        pulumi.decodeString,
      ),
    );
  }
}
