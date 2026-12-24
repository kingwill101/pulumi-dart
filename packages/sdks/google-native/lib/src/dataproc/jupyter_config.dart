// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jupyter_config_kernel.dart';

/// Jupyter configuration for an interactive session.
class const JupyterConfig({
  /// Optional. Display name, shown in the Jupyter kernelspec card.
  final pulumi.Input<String?>? displayName,

  /// Optional. Kernel
  final pulumi.Input<JupyterConfigKernel?>? kernel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'kernel':
          ?pulumi.Input.mapOptionalInputValue<JupyterConfigKernel, String>(
            kernel,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      kernel: pulumi.decodeEnumOptionalInput(
        map['kernel'],
        JupyterConfigKernel.fromValue,
      ),
    );
  }
}
