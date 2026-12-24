// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_type_enum_value_response.dart';
import 'notebook_instance_status_enum_value_response.dart';

/// Definition of awsSageMakerNotebookInstanceSummary
class const AwsSageMakerNotebookInstanceSummaryPropertiesResponse({
  /// &lt;p&gt;An array of up to three Git repositories associated with the notebook instance. These can be either the names of Git repositories stored as resources in your account, or the URL of Git repositories in &lt;a href='https://docs.aws.amazon.com/codecommit/latest/userguide/welcome.html'&gt;Amazon Web Services CodeCommit&lt;/a&gt; or in any other Git repository. These repositories are cloned at the same level as the default repository of your notebook instance. For more information, see &lt;a href='https://docs.aws.amazon.com/sagemaker/latest/dg/nbi-git-repo.html'&gt;Associating Git Repositories with SageMaker Notebook Instances&lt;/a&gt;.&lt;/p&gt;
  final pulumi.Input<List<String>?>? additionalCodeRepositories,

  /// &lt;p&gt;A timestamp that shows when the notebook instance was created.&lt;/p&gt;
  final pulumi.Input<String?>? creationTime,

  /// &lt;p&gt;The Git repository associated with the notebook instance as its default code repository. This can be either the name of a Git repository stored as a resource in your account, or the URL of a Git repository in &lt;a href='https://docs.aws.amazon.com/codecommit/latest/userguide/welcome.html'&gt;Amazon Web Services CodeCommit&lt;/a&gt; or in any other Git repository. When you open a notebook instance, it opens in the directory that contains this repository. For more information, see &lt;a href='https://docs.aws.amazon.com/sagemaker/latest/dg/nbi-git-repo.html'&gt;Associating Git Repositories with SageMaker Notebook Instances&lt;/a&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? defaultCodeRepository,

  /// &lt;p&gt;The type of ML compute instance that the notebook instance is running on.&lt;/p&gt;
  final pulumi.Input<InstanceTypeEnumValueResponse?>? instanceType,

  /// &lt;p&gt;A timestamp that shows when the notebook instance was last modified.&lt;/p&gt;
  final pulumi.Input<String?>? lastModifiedTime,

  /// &lt;p&gt;The Amazon Resource Name (ARN) of the notebook instance.&lt;/p&gt;
  final pulumi.Input<String?>? notebookInstanceArn,

  /// &lt;p&gt;The name of a notebook instance lifecycle configuration associated with this notebook instance.&lt;/p&gt; &lt;p&gt;For information about notebook instance lifestyle configurations, see &lt;a href='https://docs.aws.amazon.com/sagemaker/latest/dg/notebook-lifecycle-config.html'&gt;Step 2.1: (Optional) Customize a Notebook Instance&lt;/a&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? notebookInstanceLifecycleConfigName,

  /// &lt;p&gt;The name of the notebook instance that you want a summary for.&lt;/p&gt;
  final pulumi.Input<String?>? notebookInstanceName,

  /// &lt;p&gt;The status of the notebook instance.&lt;/p&gt;
  final pulumi.Input<NotebookInstanceStatusEnumValueResponse?>?
  notebookInstanceStatus,

  /// &lt;p&gt;The URL that you use to connect to the Jupyter notebook running in your notebook instance. &lt;/p&gt;
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalCodeRepositories': ?additionalCodeRepositories,
      'creationTime': ?creationTime,
      'defaultCodeRepository': ?defaultCodeRepository,
      'instanceType':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceTypeEnumValueResponse,
            Map<String, dynamic>
          >(instanceType, (value) => value.toMap()),
      'lastModifiedTime': ?lastModifiedTime,
      'notebookInstanceArn': ?notebookInstanceArn,
      'notebookInstanceLifecycleConfigName':
          ?notebookInstanceLifecycleConfigName,
      'notebookInstanceName': ?notebookInstanceName,
      'notebookInstanceStatus':
          ?pulumi.Input.mapOptionalInputValue<
            NotebookInstanceStatusEnumValueResponse,
            Map<String, dynamic>
          >(notebookInstanceStatus, (value) => value.toMap()),
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalCodeRepositories: pulumi.decodeOptionalInput(
        map['additionalCodeRepositories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      defaultCodeRepository: pulumi.decodeOptionalInput(
        map['defaultCodeRepository'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeOptionalObjectInput(
        map['instanceType'],
        InstanceTypeEnumValueResponse.fromMap,
      ),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      notebookInstanceArn: pulumi.decodeOptionalInput(
        map['notebookInstanceArn'],
        pulumi.decodeString,
      ),
      notebookInstanceLifecycleConfigName: pulumi.decodeOptionalInput(
        map['notebookInstanceLifecycleConfigName'],
        pulumi.decodeString,
      ),
      notebookInstanceName: pulumi.decodeOptionalInput(
        map['notebookInstanceName'],
        pulumi.decodeString,
      ),
      notebookInstanceStatus: pulumi.decodeOptionalObjectInput(
        map['notebookInstanceStatus'],
        NotebookInstanceStatusEnumValueResponse.fromMap,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
