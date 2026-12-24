// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notebook_execution_workbench_runtime_custom_container_image.dart';
import 'notebook_execution_workbench_runtime_vm_image.dart';

class const NotebookExecutionWorkbenchRuntime({
  /// Use a container image to start the workbench instance.
  /// Structure is documented below.
  final pulumi.Input<NotebookExecutionWorkbenchRuntimeCustomContainerImage?>?
  customContainerImage,

  /// Custom Compute Engine VM image for the Workbench instance.
  /// Structure is documented below.
  final pulumi.Input<NotebookExecutionWorkbenchRuntimeVmImage?>? vmImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customContainerImage':
          ?pulumi.Input.mapOptionalInputValue<
            NotebookExecutionWorkbenchRuntimeCustomContainerImage,
            Map<String, dynamic>
          >(customContainerImage, (value) => value.toMap()),
      'vmImage':
          ?pulumi.Input.mapOptionalInputValue<
            NotebookExecutionWorkbenchRuntimeVmImage,
            Map<String, dynamic>
          >(vmImage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customContainerImage: pulumi.decodeOptionalObjectInput(
        map['customContainerImage'],
        NotebookExecutionWorkbenchRuntimeCustomContainerImage.fromMap,
      ),
      vmImage: pulumi.decodeOptionalObjectInput(
        map['vmImage'],
        NotebookExecutionWorkbenchRuntimeVmImage.fromMap,
      ),
    );
  }
}
