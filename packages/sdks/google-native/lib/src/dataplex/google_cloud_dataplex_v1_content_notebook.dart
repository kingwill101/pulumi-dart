// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_content_notebook_kernel_type.dart';

/// Configuration for Notebook content.
class const GoogleCloudDataplexV1ContentNotebook({
  /// Kernel Type of the notebook.
  required final pulumi.Input<GoogleCloudDataplexV1ContentNotebookKernelType>
  kernelType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kernelType':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1ContentNotebookKernelType,
            String
          >(kernelType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kernelType: pulumi.decodeEnumInput(
        map['kernelType'],
        GoogleCloudDataplexV1ContentNotebookKernelType.fromValue,
      ),
    );
  }
}
