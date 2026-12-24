// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_notebook_infrastructure_spec_batch.dart';
import 'task_notebook_infrastructure_spec_container_image.dart';
import 'task_notebook_infrastructure_spec_vpc_network.dart';

class const TaskNotebookInfrastructureSpec({
  /// Compute resources needed for a Task when using Dataproc Serverless.
  /// Structure is documented below.
  final pulumi.Input<TaskNotebookInfrastructureSpecBatch?>? batch,

  /// Container Image Runtime Configuration.
  /// Structure is documented below.
  final pulumi.Input<TaskNotebookInfrastructureSpecContainerImage?>?
  containerImage,

  /// Vpc network.
  /// Structure is documented below.
  final pulumi.Input<TaskNotebookInfrastructureSpecVpcNetwork?>? vpcNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batch':
          ?pulumi.Input.mapOptionalInputValue<
            TaskNotebookInfrastructureSpecBatch,
            Map<String, dynamic>
          >(batch, (value) => value.toMap()),
      'containerImage':
          ?pulumi.Input.mapOptionalInputValue<
            TaskNotebookInfrastructureSpecContainerImage,
            Map<String, dynamic>
          >(containerImage, (value) => value.toMap()),
      'vpcNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            TaskNotebookInfrastructureSpecVpcNetwork,
            Map<String, dynamic>
          >(vpcNetwork, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batch: pulumi.decodeOptionalObjectInput(
        map['batch'],
        TaskNotebookInfrastructureSpecBatch.fromMap,
      ),
      containerImage: pulumi.decodeOptionalObjectInput(
        map['containerImage'],
        TaskNotebookInfrastructureSpecContainerImage.fromMap,
      ),
      vpcNetwork: pulumi.decodeOptionalObjectInput(
        map['vpcNetwork'],
        TaskNotebookInfrastructureSpecVpcNetwork.fromMap,
      ),
    );
  }
}
