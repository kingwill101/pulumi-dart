// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Error handling options upon a build failure
class ImageTemplatePropertiesResponseErrorHandling {
  /// If there is a customizer error and this field is set to 'cleanup', the build VM and associated network resources will be cleaned up. This is the default behavior. If there is a customizer error and this field is set to 'abort', the build VM will be preserved.
  final pulumi.Input<String?>? onCustomizerError;

  /// If there is a validation error and this field is set to 'cleanup', the build VM and associated network resources will be cleaned up. This is the default behavior. If there is a validation error and this field is set to 'abort', the build VM will be preserved.
  final pulumi.Input<String?>? onValidationError;

  /// Creates a new [ImageTemplatePropertiesResponseErrorHandling].
  /// [onCustomizerError] If there is a customizer error and this field is set to 'cleanup', the build VM and associated network resources will be cleaned up. This is the default behavior. If there is a customizer error and this field is set to 'abort', the build VM will be preserved.
  /// [onValidationError] If there is a validation error and this field is set to 'cleanup', the build VM and associated network resources will be cleaned up. This is the default behavior. If there is a validation error and this field is set to 'abort', the build VM will be preserved.
  new({
    pulumi.Input<String?>? onCustomizerError,
    pulumi.Input<String?>? onValidationError,
  }) : onCustomizerError =
           onCustomizerError ?? pulumi.Input.fromValue('cleanup'),
       onValidationError =
           onValidationError ?? pulumi.Input.fromValue('cleanup');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onCustomizerError': ?onCustomizerError,
      'onValidationError': ?onValidationError,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onCustomizerError: pulumi.decodeOptionalInput(
        map['onCustomizerError'],
        pulumi.decodeString,
      ),
      onValidationError: pulumi.decodeOptionalInput(
        map['onValidationError'],
        pulumi.decodeString,
      ),
    );
  }
}
