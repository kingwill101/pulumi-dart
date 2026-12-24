// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_safety.dart';
import 'model_settings.dart';

class const ServerlessEndpointProperties({
  /// [Required] Specifies the authentication mode for the Serverless endpoint.
  required final pulumi.Input<dynamic> authMode,

  /// Specifies the content safety options. If omitted, the default content safety settings will be configured
  final pulumi.Input<ContentSafety?>? contentSafety,

  /// The model settings (model id) for the model being serviced on the ServerlessEndpoint.
  final pulumi.Input<ModelSettings?>? modelSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMode': authMode,
      'contentSafety':
          ?pulumi.Input.mapOptionalInputValue<
            ContentSafety,
            Map<String, dynamic>
          >(contentSafety, (value) => value.toMap()),
      'modelSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ModelSettings,
            Map<String, dynamic>
          >(modelSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMode: pulumi.decodeInput(map['authMode'], (value) => value),
      contentSafety: pulumi.decodeOptionalObjectInput(
        map['contentSafety'],
        ContentSafety.fromMap,
      ),
      modelSettings: pulumi.decodeOptionalObjectInput(
        map['modelSettings'],
        ModelSettings.fromMap,
      ),
    );
  }
}
