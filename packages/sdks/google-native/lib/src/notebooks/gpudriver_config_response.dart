// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A GPU driver configuration
class const GPUDriverConfigResponse({
  /// Optional. Specify a custom Cloud Storage path where the GPU driver is stored. If not specified, we'll automatically choose from official GPU drivers.
  required final pulumi.Input<String> customGpuDriverPath,

  /// Optional. Whether the end user authorizes Google Cloud to install GPU driver on this VM instance. If this field is empty or set to false, the GPU driver won't be installed. Only applicable to instances with GPUs.
  required final pulumi.Input<bool> enableGpuDriver,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customGpuDriverPath': customGpuDriverPath,
      'enableGpuDriver': enableGpuDriver,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customGpuDriverPath: pulumi.decodeInput(
        map['customGpuDriverPath'],
        pulumi.decodeString,
      ),
      enableGpuDriver: pulumi.decodeInput(
        map['enableGpuDriver'],
        pulumi.decodeBool,
      ),
    );
  }
}
