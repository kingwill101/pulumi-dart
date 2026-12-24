// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Denoise preprocessing configuration. **Note:** This configuration is not supported.
class const DenoiseResponse({
  /// Set strength of the denoise. Enter a value between 0 and 1. The higher the value, the smoother the image. 0 is no denoising. The default is 0.
  required final pulumi.Input<double> strength,

  /// Set the denoiser mode. The default is `standard`. Supported denoiser modes: - `standard` - `grain`
  required final pulumi.Input<String> tune,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'strength': strength, 'tune': tune};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      strength: pulumi.decodeInput(map['strength'], pulumi.decodeNumber),
      tune: pulumi.decodeInput(map['tune'], pulumi.decodeString),
    );
  }
}
